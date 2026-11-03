import struct
from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
pal = open('D:/Gba/mGBA-0.10.3-win64/OBJ.pal','rb').read()[24:]
BASE, STRIDE = 0x082C86D8, 0x800
def rgb(c):
    r = c & 0x1F; g = (c>>5)&0x1F; b = (c>>10)&0x1F
    return ((r<<3)|(r>>2), (g<<3)|(g>>2), (b<<3)|(b>>2))
def render(n, colors, path, scale=3):
    o = BASE + n*STRIDE - 0x08000000
    img = Image.new('RGB',(64,64),(0,255,0)); px = img.load()
    for t in range(64):
        tx,ty = t%8, t//8
        for y in range(8):
            for x in range(8):
                b = rom[o+t*32+y*4+x//2]
                v = (b>>4) if x&1 else (b&0xF)
                if v == 0: continue
                px[tx*8+x, ty*8+y] = colors[v]
    img = img.resize((64*scale,64*scale), Image.NEAREST)
    img.save(path); print(path)
for endian in ('<','>'):
    vals = [struct.unpack_from(endian+'H', pal, i*2)[0] for i in range(512)]
    for tag, start in (('off256', 224), ('off512', 480)):
        cols = [rgb(vals[start+i]) for i in range(16)]
        render(78, cols, 'D:/Gba/analysis/out/thomas_%s_%s.png' % (tag, 'le' if endian=='<' else 'be'))