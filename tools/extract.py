"""Extracts the main content of saved edlow.com pages into JSON (paragraphs, headings, list items,
images, links, and table rows).
Usage: python3 -I tools/extract.py <html-dir> <out.json> <page>...
Each page's HTML is read from <html-dir>/<page>.html."""
import json, re, sys
from html.parser import HTMLParser

BLOCK = {'p', 'li', 'h2', 'h3', 'h4', 'blockquote', 'tr'}
CELL = {'td', 'th'}

class Content(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.depth, self.in_node, self.armed = 0, False, False
        self.blocks, self.cur, self.cur_tag = [], None, None
        self.cells = None

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        cls = (a.get('class') or '').split()
        if tag == 'div':
            if self.in_node:
                self.depth += 1
            elif 'node' in cls:
                self.armed = True
            elif self.armed and 'content' in cls:
                self.in_node, self.depth, self.armed = True, 1, False
            return
        if not self.in_node:
            return
        if tag == 'img':
            self.blocks.append({'t': 'img', 'src': a.get('src', '')})
        elif tag == 'br' and self.cur is not None:
            self.cur.append('\n')
        elif tag == 'a' and a.get('href', '').startswith('http'):
            self.blocks.append({'t': 'link', 'href': a['href']})
        elif tag == 'tr':
            self.cells, self.cur, self.cur_tag = [], None, 'tr'
        elif tag in CELL and self.cells is not None:
            self.cur = []
        elif tag in BLOCK and self.cur is None and self.cells is None:
            self.cur, self.cur_tag = [], tag

    def _text(self):
        return re.sub(r'[ \t ]+', ' ', ''.join(self.cur)).strip()

    def handle_endtag(self, tag):
        if tag == 'div' and self.in_node:
            self.depth -= 1
            if self.depth == 0:
                self.in_node = False
            return
        if not self.in_node:
            return
        if tag in CELL and self.cells is not None and self.cur is not None:
            self.cells.append(self._text())
            self.cur = None
        elif tag == 'tr' and self.cells is not None:
            if any(self.cells):
                self.blocks.append({'t': 'row', 'cells': self.cells})
            self.cells, self.cur_tag = None, None
        elif tag == self.cur_tag and self.cur is not None and self.cells is None:
            for part in re.split(r'\n\s*\n|\n', self._text()):
                part = part.strip()
                if part:
                    self.blocks.append({'t': self.cur_tag, 'text': part})
            self.cur, self.cur_tag = None, None

    def handle_data(self, data):
        if self.in_node and self.cur is not None:
            self.cur.append(data)

out = {}
for page in sys.argv[3:]:
    with open(f'{sys.argv[1]}/{page}.html', encoding='utf-8', errors='replace') as fh:
        p = Content()
        p.feed(fh.read())
    blocks = []
    for b in p.blocks:
        if b.get('text', '').startswith(('Back to Top', 'AttachmentSize')):
            continue
        if blocks and b == blocks[-1]:
            continue
        blocks.append(b)
    out[page] = blocks
with open(sys.argv[2], 'w', encoding='utf-8') as fh:
    json.dump(out, fh, ensure_ascii=False, indent=1)
print({k: len(v) for k, v in out.items()})
