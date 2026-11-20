"""Run the model's SPARQL queries through Sysmantic and return the answers as pandas DataFrames.

The queries live with the model in model/sysml/queries/*.rq (and queries/checks/*.rq). Each starts with a
header:

    # title: Requirements allocation sheet
    # sehb: 4.3.1.2.2, Glossary
    # description: ...

Usage:
    from sysmantic_client import Sysmantic
    sy = Sysmantic()
    df = sy.run('requirements-allocation-sheet')
    sy.info('requirements-allocation-sheet')   # -> {'title', 'sehb', 'description', 'sparql'}
"""
import json
import re
import subprocess
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parent.parent
WORKSPACE = ROOT / 'model' / 'sysml'
QUERIES = WORKSPACE / 'queries'

_TUPLE_ITEM = re.compile(r'"((?:[^"\\]|\\.)*)"|([^,\s()][^,()]*)')


def parse_value(v):
    """Turn a SPARQL literal into a Python value.

    `eval:value` returns SysML string values with their quotes ("\"Moon\"") and sequences as text
    ("(\"Moon\", \"Mars\")"); numbers arrive as xsd:double. These become plain str, list and int/float.
    """
    if v is None:
        return None
    if not isinstance(v, str):
        return v
    s = v.strip()
    if s.startswith('(') and s.endswith(')'):
        return [a.encode().decode('unicode_escape') if a else b.strip() for a, b in _TUPLE_ITEM.findall(s[1:-1])]
    if len(s) >= 2 and s[0] == '"' and s[-1] == '"':
        return s[1:-1].replace('\\"', '"').replace('\\\\', '\\')
    return v


def _convert(binding):
    if binding is None:
        return None
    value, dtype = binding.get('value'), binding.get('datatype', '')
    if dtype.endswith('#boolean'):
        return value == 'true'
    if dtype.endswith(('#double', '#decimal', '#float', '#integer', '#int', '#long')):
        num = float(value)
        return int(num) if num.is_integer() else num
    return parse_value(value)


class Sysmantic:
    def __init__(self, workspace=WORKSPACE):
        self.workspace = Path(workspace)
        self.url = self._server_url()

    # -- server --------------------------------------------------------------------------------------------
    def _server_url(self):
        """The workspace's server address (`sysmantic inspect`); any sysmantic command starts it on demand."""
        for attempt in range(2):
            out = subprocess.run(['sysmantic', 'inspect', '--workspace', str(self.workspace), '--json'],
                                 capture_output=True, text=True)
            try:
                info = json.loads(out.stdout)
                if Path(info.get('workspace', '')).resolve() == self.workspace.resolve() and self._alive(info['url']):
                    return info['url']
            except (json.JSONDecodeError, KeyError):
                pass
            subprocess.run(['sysmantic', 'check', '--workspace', str(self.workspace)], capture_output=True, text=True)
        raise RuntimeError(f'could not reach the Sysmantic server for {self.workspace}: {out.stdout}{out.stderr}')

    @staticmethod
    def _alive(url):
        try:
            urllib.request.urlopen(f'{url}/inspect', timeout=2)
            return True
        except (urllib.error.URLError, OSError):
            return False

    # -- queries -------------------------------------------------------------------------------------------
    @staticmethod
    def path(name):
        p = QUERIES / f'{name}.rq'
        return p if p.exists() else QUERIES / 'checks' / f'{name}.rq'

    def info(self, name):
        text = self.path(name).read_text()
        head = dict(re.findall(r'^# (\w+): (.*)$', text, flags=re.M))
        body = '\n'.join(l for l in text.splitlines() if not l.startswith('# '))
        return {'name': name, 'title': head.get('title', name), 'sehb': head.get('sehb', ''),
                'description': head.get('description', ''), 'sparql': body.strip()}

    def sparql(self, query):
        """Run SPARQL text; returns a DataFrame."""
        data = urllib.parse.urlencode({'query': query}).encode()
        req = urllib.request.Request(f'{self.url}/query', data=data,
                                     headers={'Accept': 'application/sparql-results+json'})
        with urllib.request.urlopen(req, timeout=120) as r:
            res = json.load(r)
        cols = res['head']['vars']
        rows = [{c: _convert(b.get(c)) for c in cols} for b in res['results']['bindings']]
        return pd.DataFrame(rows, columns=cols)

    def run(self, name):
        """Run a named query from model/sysml/queries; returns a DataFrame."""
        return self.sparql(self.path(name).read_text())

    def checks(self):
        """Run every traceability check (queries/checks/*.rq)."""
        rows = []
        for p in sorted((QUERIES / 'checks').glob('*.rq')):
            r = self.run(p.stem).iloc[0]
            rows.append({**self.info(p.stem), 'passing': int(r['passing']), 'total': int(r['total'])})
        return pd.DataFrame(rows)

    def check_model(self):
        """`sysmantic check` on the workspace, as {'errors', 'warnings', 'infos', 'files'}."""
        out = subprocess.run(['sysmantic', 'check', '--workspace', str(self.workspace), '--json'],
                             capture_output=True, text=True)
        try:
            res = json.loads(out.stdout)
            return {'errors': res.get('errors', 0), 'warnings': res.get('warnings', 0),
                    'infos': res.get('infos', 0), 'files': len(res.get('files', []))}
        except json.JSONDecodeError:
            return {'errors': None, 'warnings': None, 'infos': None, 'files': None, 'raw': out.stdout + out.stderr}
