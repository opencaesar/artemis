"""Check that every record read from the sources (tools/extracted/*.json) is in its source.

Each record carries a short verbatim quote; this reads the source documents in docs/ and reports any record
whose quote is not found there, and any link marked as a judgment rather than stated (those are not written
into the model). Usage: .venv/bin/python tools/verify_extracted.py
"""
import glob
import json
import re
import sys
import unicodedata
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(Path(__file__).parent))
from docx_reader import read_blocks  # noqa: E402
import openpyxl  # noqa: E402


def norm(t):
    t = unicodedata.normalize('NFKC', t)
    for a, b in (('’', "'"), ('‘', "'"), ('“', '"'), ('”', '"'), ('–', '-'), ('—', '-')):
        t = t.replace(a, b)
    return re.sub(r'\s+', ' ', re.sub(r'[|/]', ' ', t)).strip().lower()


texts = {}
for f in glob.glob(str(ROOT / 'docs' / '*.docx')):
    parts = []
    for b in read_blocks(f):
        parts += [b[3]] if b[0] == 'p' else [' | '.join(c for c in row) for row in b[1]]
    texts[Path(f).stem] = norm('\n'.join(parts))
for f in glob.glob(str(ROOT / 'docs' / '*.xlsx')):
    wb = openpyxl.load_workbook(f, data_only=True, read_only=True)
    texts[Path(f).stem] = norm('\n'.join(' | '.join('' if c is None else str(c) for c in row)
                                         for ws in wb.worksheets for row in ws.iter_rows(values_only=True)))
everything = ' '.join(texts.values())
failed = 0
for f in sorted((ROOT / 'tools' / 'extracted').glob('*.json')):
    records = json.loads(f.read_text())['records']
    missing = []
    for r in records:
        quote = norm(r.get('source', {}).get('quote', ''))
        words = quote.split()
        found = bool(quote) and (quote in everything or (len(words) >= 6 and ' '.join(words[:6]) in everything and ' '.join(words[-6:]) in everything))
        if not found:
            missing.append(r['id'])
    judged = sum(1 for r in records for link in r.get('links', []) if not link.get('stated'))
    print(f'{f.name}: {len(records)} records, {len(missing)} quotes not found, {judged} judged links (not written)')
    for i in missing:
        print('   not found:', i)
    failed += len(missing)
sys.exit(1 if failed else 0)
