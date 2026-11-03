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
LAYOUTS = {
 'thomas': (56,80,[(0,48,32,32,0),(32,48,32,32,16),(16,0,32,16,32),(8,16,32,32,40),(40,16,16,32,56)]),
 'elli':   (56,80,[(24,48,32,32,0),(0,0,32,16,16),(32,0,16,16,24),(0,48,16,32,28),(16,48,8,32,36),(0,16,32,32,40),(32,16,16,32,56)]),
 'yu':     (48,56,[(0,48,32,32,0),(32,48,16,32,16),(0,24,32,16,24),(32,24,16,16,32),(0,40,32,8,36),(32,40,16,8,40)]),
}
def render(idx, paln, lay):
    W,H,parts = LAYOUTS[lay]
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
BLOCK = 46
pals = [33,34,35,36,38]
lays = ['thomas','elli','yu']
S=3; CW,CH=56*S,80*S
sheet=Image.new('RGB',(len(pals)*(CW+6), len(lays)*(CH+16)),(0,0,0)); dr=ImageDraw.Draw(sheet)
for j,lay in enumerate(lays):
    for i,pn in enumerate(pals):
        im=render(BLOCK,pn,lay)
        im=im.resize((im.width*S,im.height*S),Image.NEAREST)
        x=i*(CW+6); y=j*(CH+16)
        sheet.paste(im,(x,y+16))
        dr.text((x+2,y+2),'%s/pal%d'%(lay,pn),fill=(255,255,0))
sheet.save('D:/Gba/analysis/out/block46.png'); print(sheet.size)