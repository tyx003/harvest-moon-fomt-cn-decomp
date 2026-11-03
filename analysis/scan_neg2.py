import struct
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
POOL = 0x082C86D8; PALBASE = 0x083111FC
def pal(n):
    o = PALBASE + n*0x20 - 0x08000000
    vals=[struct.unpack_from('<H',rom,o+i*2)[0] for i in range(16)]
    def rgb(c):
        r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
        return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
    d={i:rgb(vals[i]) for i in range(16)}; d[0]=(0,255,0); return d
def grid(idx, P, cols=8):
    base=POOL+idx*0x800-0x08000000
    if base < 0 or base+0x800 > len(rom): return None
    rows=64//cols
    img=Image.new('RGB',(cols*8,rows*8),(0,255,0)); px=img.load()
    for t in range(64):
        tx,ty=t%cols,t//cols; o=base+t*32
        for y in range(8):
            for x in range(8):
                b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                if v: px[tx*8+x,ty*8+y]=P[v]
    return img
P=pal(35)
print('块号  地址        非零字节 全透明tile数')
for idx in range(-40,2):
    base=POOL+idx*0x800-0x08000000
    if base<0 or base+0x800>len(rom): continue
    chunk=rom[base:base+0x800]
    nz=sum(1 for b in chunk if b)
    empt=sum(1 for t in range(64) if chunk[t*32:(t+1)*32]==b'\x00'*32)
    print('%4d  0x%07X  %5d  %2d' % (idx, POOL+idx*0x800, nz, empt))
blocks=list(range(-44,-19))
S=2; cols=8; CW=64*S; CH=64*S
rows=(len(blocks)+cols-1)//cols
sheet=Image.new('RGB',(cols*(CW+4), rows*(CH+14)),(0,0,0)); dr=ImageDraw.Draw(sheet)
for i,idx in enumerate(blocks):
    im=grid(idx,P)
    x=(i%cols)*(CW+4); y=(i//cols)*(CH+14)
    if im is not None: sheet.paste(im.resize((CW,CH),Image.NEAREST),(x,y+14))
    dr.text((x+2,y),'%d'%idx,fill=(255,255,0))
sheet.save('D:/Gba/analysis/out/scan_neg2.png'); print('saved', sheet.size)