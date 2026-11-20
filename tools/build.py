"""Build the HTML outputs from the SysML model (the maintained source; change it only with Sysmantic `update`):

1. sysmantic check   validate model/sysml; stop on any error or warning
2. notebooks       execute notebooks/*.ipynb (each runs SPARQL queries from model/sysml/queries through Sysmantic)
                   and export each to dashboard/notebooks/<name>.html; 09_Dashboard also writes the dashboard app
                   with its data (dashboard/index.html + data.js)

The documents -> SysML import (tools/import_docs.py) is a separate, one-time step.
Usage: .venv/bin/python tools/build.py
"""
import re
import shutil
import subprocess
import sys
from pathlib import Path

import nbformat
from nbclient import NotebookClient
from nbclient.exceptions import CellExecutionError
from nbconvert import HTMLExporter

ROOT = Path(__file__).resolve().parent.parent
WORKSPACE = ROOT / 'model' / 'sysml'
OUT = ROOT / 'dashboard'

print('== Validating the SysML with Sysmantic', flush=True)
check = subprocess.run(['sysmantic', 'check', '--workspace', str(WORKSPACE)], capture_output=True, text=True)
report = (check.stdout + check.stderr).strip()
print('\n'.join(l for l in report.splitlines() if not l.startswith('sysmantic: starting')))
summary = re.search(r'(\d+) errors, (\d+) warnings', report)
if check.returncode != 0 or not summary or summary.groups() != ('0', '0'):
    sys.exit('SysML validation failed (see sysmantic output above)')

print('\n== Executing the notebooks (each runs SPARQL queries through Sysmantic)', flush=True)
shutil.rmtree(OUT, ignore_errors=True)
(OUT / 'notebooks').mkdir(parents=True)
exporter = HTMLExporter(exclude_input=False, exclude_input_prompt=True, exclude_output_prompt=True)
failed = []
for path in sorted((ROOT / 'notebooks').glob('*.ipynb')):
    nb = nbformat.read(path, as_version=4)
    try:
        NotebookClient(nb, timeout=300, kernel_name='python3', resources={'metadata': {'path': str(path.parent)}}).execute()
    except CellExecutionError as e:
        failed.append(path.stem)
        print('FAILED', path.stem, '\n'.join([l for l in str(e).splitlines() if l.strip()][:14]), file=sys.stderr)
        continue
    html, _ = exporter.from_notebook_node(nb)
    html = re.sub(r'href="(\d\d_[A-Za-z_&]+)\.ipynb"', r'href="\1.html"', html)
    (OUT / 'notebooks' / f'{path.stem}.html').write_text(html)
    print('  executed and exported', path.stem)
if failed:
    sys.exit('failed notebooks: ' + ', '.join(failed))
print(f'\n  dashboard: {(OUT / "index.html").relative_to(ROOT)}; notebooks: {(OUT / "notebooks").relative_to(ROOT)}/')
