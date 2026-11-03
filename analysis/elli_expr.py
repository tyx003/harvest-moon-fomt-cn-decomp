import struct
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
POOL = 0x082C86D8
PALBASE = 0x083111FC
def pal(n):
    o = PALBASE + n*0x20 - 0x08000000
    vals=[struct.unpack_from('<H',rom,o+i*2)[0] for i in range(16)]
    def rgb(c):
        r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
        return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
    d={i:rgb(vals[i]) for i in range(16)}; d[0]=(0,255,0); return d
# 爱丽布局（8 块，从 OAM 得来）
parts=[(24,48,32,32,0),(0,0,32,16,16),(32,0,16,16,24),(0,48,16,32,28),(16,48,8,32,36),(0,16,32,32,40),(32,16,16,32,56),(48,32,8,16,64)]
W,H=56,80
def render(idx, paln):
    P=pal(paln); base=POOL+idx*0x800
    img=Image.new('RGB',(W,H),(0,255,0)); px=img.load()
    for (ox,oy,w,h,to) in parts:
        tw,th=w//8,h//8
        for t in range(tw*th):
            tx,ty=t%tw,t//tw; o=base+(to+t)*32-0x08000000
            for y in range(8):
                for x in range(8):
                    b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                    if v==0: continue
                    dx,dy=ox+tx*8+x, oy+ty*8+y
                    if 0<=dx<W and 0<=dy<H: px[dx,dy]=P[v]
    return img
tests=[80,81,82,83,84,85,86]
S=3; sheet=Image.new('RGB',(len(tests)*(W*S+6), H*S+14),(0,0,0)); dr=ImageDraw.Draw(sheet)
for i,idx in enumerate(tests):
    im=render(idx,36).resize((W*S,H*S),Image.NEAREST)
    sheet.paste(im,(i*(W*S+6),14)); dr.text((i*(W*S+6)+2,2),'block %d/pal36'%idx,fill=(255,255,0))
sheet.save('D:/Gba/analysis/out/elli_expr.png'); print(sheet.size)