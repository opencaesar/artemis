"""Run the model's SPARQL queries through Sysmantic and return the answers as pandas DataFrames.

The queries live with the model in model/queries/*.rq (and queries/checks/*.rq). Each starts with a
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
import os
import re
import shutil
import subprocess
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parent.parent
WORKSPACE = ROOT  # the Sysmantic workspace (sysmantic.toml); the model is in model/
MODEL = ROOT / 'model'
QUERIES = MODEL / 'queries'

EDITOR_EXTENSIONS = ['.vscode', '.vscode-insiders', '.vscode-oss', '.cursor', '.windsurf']


def sysmantic_command():
    """The `sysmantic` command: $SYSMANTIC, else `sysmantic` on the PATH, else the one carried by the newest
    Sysmantic extension installed in VS Code (or Insiders, VSCodium, Cursor, Windsurf)."""
    if os.environ.get('SYSMANTIC'):
        return os.environ['SYSMANTIC']
    if shutil.which('sysmantic'):
        return 'sysmantic'
    exe = 'sysmantic.exe' if os.name == 'nt' else 'sysmantic'
    found = []
    for editor in EDITOR_EXTENSIONS:
        for ext in (Path.home() / editor / 'extensions').glob('modelware.sysmantic-*'):
            binary = ext / 'bin' / exe
            if binary.is_file():
                version = re.match(r'modelware\.sysmantic-(\d+)\.(\d+)\.(\d+)', ext.name)
                found.append((tuple(map(int, version.groups())) if version else (0, 0, 0), str(binary)))
    if found:
        return max(found)[1]
    raise FileNotFoundError('Sysmantic not found: install the Sysmantic extension in VS Code '
                            '(https://github.com/modelware/sysmantic#vs-code-extension), or set SYSMANTIC '
                            'to the sysmantic command')


class _Command:
    """Resolves the sysmantic command when first used, so connecting to a running server needs none."""
    def __fspath__(self):
        return sysmantic_command()

    __str__ = __fspath__


SYSMANTIC = _Command()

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
        """The workspace's server address. Reuses a running server for this workspace (such as the one the
        Sysmantic VS Code extension started), found through its .sysmantic/server.json; otherwise asks
        `sysmantic inspect`, and starts one with `sysmantic check` if none is running."""
        try:
            info = json.loads((self.workspace / '.sysmantic' / 'server.json').read_text())
            if Path(info['workspace']).resolve() == self.workspace.resolve() and self._alive(info['url']):
                return info['url']
        except (OSError, json.JSONDecodeError, KeyError):
            pass
        for attempt in range(2):
            out = subprocess.run([SYSMANTIC, 'inspect', '--workspace', str(self.workspace), '--json'],
                                 capture_output=True, text=True)
            try:
                info = json.loads(out.stdout)
                if Path(info.get('workspace', '')).resolve() == self.workspace.resolve() and self._alive(info['url']):
                    return info['url']
            except (json.JSONDecodeError, KeyError):
                pass
            subprocess.run([SYSMANTIC, 'check', '--workspace', str(self.workspace)], capture_output=True, text=True)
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
        """Run a named query from model/queries; returns a DataFrame."""
        return self.sparql(self.path(name).read_text())

    def checks(self):
        """Run every traceability check (queries/checks/*.rq)."""
        rows = []
        for p in sorted((QUERIES / 'checks').glob('*.rq')):
            r = self.run(p.stem).iloc[0]
            rows.append({**self.info(p.stem), 'passing': int(r['passing']), 'total': int(r['total'])})
        return pd.DataFrame(rows)

    def check_model(self):
        """The server's diagnostics for the workspace (as `sysmantic check`), as {'errors', 'warnings', 'infos', 'files'}."""
        with urllib.request.urlopen(f'{self.url}/check', timeout=120) as r:
            res = json.loads(r.read())
        return {'errors': res.get('errors', 0), 'warnings': res.get('warnings', 0),
                'infos': res.get('infos', 0), 'files': len(res.get('files', []))}
