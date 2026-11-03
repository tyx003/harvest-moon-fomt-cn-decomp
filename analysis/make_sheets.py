import json, os
from PIL import Image, ImageDraw
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json')); blocks.sort()
tsets = [a for a,s,f in blocks if s == 0x8000]
os.makedirs('D:/Gba/analysis/out/sheets', exist_ok=True)
CELL = 256; LBL = 22; COLS = 3
per = 9
for si in range(0, len(tsets), per):
    group = tsets[si:si+per]
    rows = (len(group)+COLS-1)//COLS
    sheet = Image.new('RGB', (COLS*CELL, rows*(CELL+LBL)), (0,0,0))
    d = ImageDraw.Draw(sheet)
    for i, ts in enumerate(group):
        p = 'D:/Gba/analysis/out/ts2/%08X.png' % ts
        if not os.path.exists(p): continue
        im = Image.open(p).resize((CELL, CELL), Image.NEAREST)
        x = (i % COLS)*CELL; y = (i//COLS)*(CELL+LBL)
        sheet.paste(im, (x, y+LBL))
        d.text((x+4, y+4), '0x%08X' % ts, fill=(255,255,255))
    out = 'D:/Gba/analysis/out/sheets/sheet_%d.png' % (si//per+1)
    sheet.save(out); print(out, sheet.size)