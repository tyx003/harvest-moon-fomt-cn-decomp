import struct
from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
pal = open('D:/Gba/mGBA-0.10.3-win64/OBJ.pal','rb').read()[24:]
TILEBASE = 0x082EF6D8 - 0x180*32   # 让 tile 号可直接索引
# (x, y, w, h, tile)
parts = [(8,72,32,32,0x180), (40,72,32,32,0x190), (24,24,32,16,0x1A0), (16,40,32,32,0x1A8), (48,40,16,32,0x1B8)]
X0, Y0 = 8, 24
W, H = 64-8, 104-24
def rgb(c):
    r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
    return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
vals = [struct.unpack_from('<H', pal, i*2)[0] for i in range(512)]
cols = [rgb(vals[224+i]) for i in range(16)]
def draw(use_pal, path, scale=4):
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
                    if 0 <= dx < W and 0 <= dy < H:
                        px[dx,dy] = cols[v] if use_pal else (v*17,v*17,v*17)
    img = img.resize((W*scale,H*scale), Image.NEAREST)
    img.save(path); print(path, img.size)
draw(False, 'D:/Gba/analysis/out/thomas_gray.png')
draw(True,  'D:/Gba/analysis/out/thomas_color.png')