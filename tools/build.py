"""Validate the SysML model with Sysmantic: `sysmantic check` on the workspace (the repo root; the model is
in model/), failing on any error or warning.

The command is $SYSMANTIC, else `sysmantic` on the PATH, else the one carried by the newest Sysmantic
extension installed in VS Code (or Insiders, VSCodium, Cursor, Windsurf).
Usage: python3 tools/build.py
"""
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
EDITORS = ['.vscode', '.vscode-insiders', '.vscode-oss', '.cursor', '.windsurf']


def sysmantic():
    if os.environ.get('SYSMANTIC'):
        return os.environ['SYSMANTIC']
    if shutil.which('sysmantic'):
        return 'sysmantic'
    exe = 'sysmantic.exe' if os.name == 'nt' else 'sysmantic'
    found = []
    for editor in EDITORS:
        for ext in (Path.home() / editor / 'extensions').glob('modelware.sysmantic-*'):
            version = re.match(r'modelware\.sysmantic-(\d+)\.(\d+)\.(\d+)', ext.name)
            if (ext / 'bin' / exe).is_file():
                found.append((tuple(map(int, version.groups())) if version else (0, 0, 0), str(ext / 'bin' / exe)))
    if found:
        return max(found)[1]
    sys.exit('Sysmantic not found: install it (https://github.com/modelware/sysmantic), or set SYSMANTIC')


check = subprocess.run([sysmantic(), 'check', '--workspace', str(ROOT)], capture_output=True, text=True)
report = (check.stdout + check.stderr).strip()
print('\n'.join(l for l in report.splitlines() if not l.startswith('sysmantic: starting')))
summary = re.search(r'(\d+) errors, (\d+) warnings', report)
if check.returncode != 0 or not summary or summary.groups() != ('0', '0'):
    sys.exit('SysML validation failed (see the output above)')
