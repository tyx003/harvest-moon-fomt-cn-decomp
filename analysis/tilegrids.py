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
def grid(idx, paln, cols=8):
    P=pal(paln); base=POOL+idx*0x800
    rows=64//cols
    img=Image.new('RGB',(cols*8,rows*8),(0,255,0)); px=img.load()
    for t in range(64):
        tx,ty=t%cols,t//cols; o=base+t*32-0x08000000
        for y in range(8):
            for x in range(8):
                b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                if v: px[tx*8+x,ty*8+y]=P[v]
    return img
blocks=[0,8,16,24,32,40,46,48,56,64,76]
S=3; cols=6
rows=(len(blocks)+cols-1)//cols
CW,CH=8*8*S,8*8*S
sheet=Image.new('RGB',(cols*(CW+6), rows*(CH+16)),(0,0,0)); dr=ImageDraw.Draw(sheet)
for i,idx in enumerate(blocks):
    im=grid(idx,35).resize((CW,CH),Image.NEAREST)
    x=(i%cols)*(CW+6); y=(i//cols)*(CH+16)
    sheet.paste(im,(x,y+16)); dr.text((x+2,y+2),'block %d'%idx,fill=(255,255,0))
sheet.save('D:/Gba/analysis/out/tilegrids.png'); print(sheet.size)