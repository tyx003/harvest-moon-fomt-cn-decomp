import struct
from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
pal_raw = open('D:/Gba/mGBA-0.10.3-win64/OBJ.pal','rb').read()[24:]
def rgb(c): return ((c&0x1F)<<3|((c&0x1F)>>2), ((c>>5)&0x1F)<<3|(((c>>5)&0x1F)>>2), ((c>>10)&0x1F)<<3|(((c>>10)&0x1F)>>2))
def render(base, ntiles, w, bank, endian, path, scale=3):
    h=(ntiles+w-1)//w
    img=Image.new('RGB',(w*8,h*8),(0,255,0)); px=img.load()
    vals=[struct.unpack_from(endian+'H',pal_raw,i*2)[0] for i in range(256)]
    for t in range(ntiles):
        tx,ty=t%w,t//w
        o=base-0x08000000+t*32
        for y in range(8):
            for x in range(8):
                b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                if v==0: continue
                px[tx*8+x,ty*8+y]=rgb(vals[bank*16+v])
    img=img.resize((w*8*scale,h*8*scale),Image.NEAREST)
    img.save(path); print(path, img.size)
for endian in ('<','>'):
    render(0x082EF6D8, 64, 8, 14, endian, 'D:/Gba/analysis/out/thomas_%s.png' % ('le' if endian=='<' else 'be'))