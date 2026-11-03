import struct
from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
TILEBASE = 0x082EF6D8 - 0x180*32
parts = {'p1':(8,72,32,32,0x180), 'p2':(40,72,32,32,0x190), 'p3':(24,24,32,16,0x1A0), 'p4':(16,40,32,32,0x1A8), 'p5':(48,40,16,32,0x1B8)}
def rom_piece(name):
    sx,sy,w,h,tile = parts[name]
    out = []; tw, th = w//8, h//8
    for t in range(tw*th):
        tx, ty = t % tw, t // tw
        o = TILEBASE + (tile+t)*32 - 0x08000000
        rows = []
        for y in range(8):
            row = []
            for x in range(8):
                b = rom[o+y*4+x//2]; row.append((b>>4) if x&1 else (b&0xF))
            rows.append(row)
        out.append((tx,ty,rows))
    grid = [[None]*w for _ in range(h)]
    for tx,ty,rows in out:
        for y in range(8):
            for x in range(8): grid[ty*8+y][tx*8+x] = rows[y][x]
    return grid
pngs = {n: Image.open('D:/Gba/mGBA-0.10.3-win64/%s.png' % n).convert('RGB') for n in '12345'}
pal = {}
for name in parts:
    g = rom_piece(name)
    w = len(g[0]); h = len(g)
    for n, im in pngs.items():
        if im.size != (w, h): continue
        px = im.load()
        ok = True; local = {}
        for y in range(h):
            for x in range(w):
                v = g[y][x]; c = px[x,y]
                if v == 0:
                    if c != (0,255,0): ok = False; break
                else:
                    if c == (0,255,0): ok = False; break
                    if v in local and local[v] != c: ok = False; break
                    local[v] = c
            if not ok: break
        if ok:
            print('%s <-> %s.png  映射颜色 %d 个' % (name, n, len(local)))
            pal.update(local)
            break
print()
print('调色板 (index -> RGB):')
for k in sorted(pal): print('  %2d: %s' % (k, pal[k]))
json = __import__('json')
json.dump({str(k): list(v) for k,v in pal.items()}, open('D:/Gba/analysis/out/thomas_pal.json','w'))