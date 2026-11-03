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
def stream(start_addr, ntiles, cols, P, scale=3):
    rows=(ntiles+cols-1)//cols
    img=Image.new('RGB',(cols*8,rows*8),(0,255,0)); px=img.load()
    base=start_addr-0x08000000
    for t in range(ntiles):
        tx,ty=t%cols,t//cols; o=base+t*32
        if o+32>len(rom): break
        for y in range(8):
            for x in range(8):
                b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                if v: px[tx*8+x,ty*8+y]=P[v]
    return img.resize((cols*8*scale,rows*8*scale),Image.NEAREST)
A = POOL + (-36)*0x800
P = pal(0)
imgs=[('128 tiles/16col', stream(A,128,16,P)), ('128 tiles/32col', stream(A,128,32,P)), ('192 tiles/24col', stream(A,192,24,P))]
sheet=Image.new('RGB',(sum(i.width+8 for _,i in imgs), max(i.height for _,i in imgs)+16),(0,0,0))
dr=ImageDraw.Draw(sheet); x=0
for name,im in imgs:
    sheet.paste(im,(x,16)); dr.text((x+2,2),name,fill=(255,255,0)); x+=im.width+8
sheet.save('D:/Gba/analysis/out/stream_m36.png'); print(sheet.size, hex(A))