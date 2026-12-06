"""Minimal .docx reader (stdlib only): yields paragraphs (with heading level) and tables."""
import re
import zipfile
import xml.etree.ElementTree as ET

W = '{http://schemas.openxmlformats.org/wordprocessingml/2006/main}'


def _text(el):
    # a line break or tab inside a paragraph separates words ('twice.' / 'Crewed'), it does not join them
    parts = []
    for x in el.iter():
        if x.tag == W + 't':
            parts.append(x.text or '')
        elif x.tag in (W + 'br', W + 'cr', W + 'tab'):
            parts.append('\n' if x.tag != W + 'tab' else ' ')
    return ''.join(parts).strip()


def read_blocks(path):
    """Return a list of blocks: ('p', level, style, text) or ('table', rows)."""
    root = ET.fromstring(zipfile.ZipFile(path).read('word/document.xml'))
    blocks = []
    for el in root.find(W + 'body'):
        if el.tag == W + 'p':
            st = el.find(f'{W}pPr/{W}pStyle')
            style = st.get(W + 'val') if st is not None else ''
            m = re.match(r'Heading(\d)', style)
            text = _text(el)
            if text:
                blocks.append(('p', int(m.group(1)) if m else 0, style, text))
        elif el.tag == W + 'tbl':
            rows = []
            for tr in el.iter(W + 'tr'):
                cells = ['\n'.join(_text(p) for p in tc.iter(W + 'p') if _text(p)) for tc in tr.findall(W + 'tc')]
                rows.append(cells)
            blocks.append(('table', rows))
    return blocks


def sections(blocks):
    """Attach to every block the current heading path (h1..h4)."""
    path = [None] * 5
    out = []
    for b in blocks:
        if b[0] == 'p' and b[1]:
            lvl = b[1]
            path[lvl] = b[3].strip()
            for i in range(lvl + 1, 5):
                path[i] = None
        out.append((tuple(path[1:]), b))
    return out
