import json
from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
pal = {int(k): tuple(v) for k,v in json.load(open('D:/Gba/analysis/out/thomas_pal.json')).items()}
TILEBASE = 0x082EF6D8 - 0x180*32
parts = [(8,72,32,32,0x180), (40,72,32,32,0x190), (24,24,32,16,0x1A0), (16,40,32,32,0x1A8), (48,40,16,32,0x1B8)]
X0, Y0 = 8, 24
W, H = 56, 80
img = Image.new('RGB', (W,H), (0,255,0)); px = img.load()
for (sx, sy, w, h, tile) in parts:
    tw, th = w//8, h//8
    for t in range(tw*th):
        tx, ty = t % tw, t // tw
        o = TILEBASE + (tile+t)*32 - 0x08000000
        for y in range(8):
            for x in range(8):
                b = rom[o+y*4+x//2]; v = (b>>4) if x&1 else (b&0xF)
                if v == 0: continue
                dx = sx - X0 + tx*8 + x; dy = sy - Y0 + ty*8 + y
                if 0 <= dx < W and 0 <= dy < H: px[dx,dy] = pal.get(v, (255,0,255))
img = img.resize((W*5,H*5), Image.NEAREST)
img.save('D:/Gba/analysis/out/thomas_final.png'); print(img.size)