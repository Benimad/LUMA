"""Cut a 4x4 icon sheet (transparent PNG) into 256 px icons.

Usage: python3 tool/slice_icon_sheet.py SHEET.png OUT_DIR name1,name2,...(16)
The grid is found from the gaps between icons, so it need not be exact.
See codex-task/09_ICON_SHEETS.md.
"""
import sys
from PIL import Image
sheet, outdir, names = sys.argv[1], sys.argv[2], sys.argv[3].split(',')
im = Image.open(sheet).convert('RGBA')
W, H = im.size
a = im.split()[3].point(lambda v: 255 if v > 128 else 0)
px = a.load()
def bands(counts, minlen=20):
    out, start = [], None
    for i, c in enumerate(counts + [0]):
        if c and start is None: start = i
        if not c and start is not None:
            if i - start >= minlen: out.append((start, i))
            start = None
    return out
def merge(bs, gap=30):
    out = []
    for b in bs:
        if out and b[0] - out[-1][1] < gap: out[-1] = (out[-1][0], b[1])
        else: out.append(b)
    return out
def cuts(bs):
    bs = merge(bs)
    c = [(b[0] + b[1]) / 2 for b in bs]
    return [0] + [int((c[i] + c[i+1]) / 2) for i in range(len(c) - 1)] + [None]
# Column centres from the first icon row; row centres from the first column.
rb_all = bands([sum(1 for x in range(W) if px[x, y]) for y in range(H)])
y0, y1 = rb_all[0]
colb = bands([sum(1 for y in range(y0, y1) if px[x, y]) for x in range(W)])
xc = cuts(colb); xc[-1] = W
x0, x1 = colb[0]
rowb = bands([sum(1 for x in range(x0, x1) if px[x, y]) for y in range(H)])
yc = cuts(rowb); yc[-1] = H
print('x', xc, 'y', yc)
if len(xc) != 5:
    xc = [W * i // 4 for i in range(5)]  # fall back to an even grid
if len(yc) != 5:
    yc = [H * i // 4 for i in range(5)]
k = 0
for r in range(4):
    for c in range(4):
        name = names[k]; k += 1
        cell = im.crop((xc[c], yc[r], xc[c+1], yc[r+1]))
        box = cell.split()[3].point(lambda v: 255 if v > 128 else 0).getbbox()
        cell = cell.crop(box)
        side = int(max(cell.size) * 1.12)
        sq = Image.new('RGBA', (side, side), (0, 0, 0, 0))
        sq.paste(cell, ((side - cell.size[0]) // 2, (side - cell.size[1]) // 2))
        sq.resize((256, 256), Image.LANCZOS).save(f'{outdir}/{name}.png', optimize=True)
        print(name, box)
