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
# 托马斯的布局 + 托马斯的 tile 起点（0x082EF6D8 是 78 号表情）
th_parts=[(0,48,32,32,0),(32,48,32,32,16),(16,0,32,16,32),(8,16,32,32,40),(40,16,16,32,56)]
TH_BASE=0x082EF6D8
def render(addr, paln, parts, W=56, H=80):
    P=pal(paln)
    img=Image.new('RGB',(W,H),(0,255,0)); px=img.load()
    for (ox,oy,w,h,to) in parts:
        tw,th=w//8,h//8
        for t in range(tw*th):
            tx,ty=t%tw,t//tw; o=addr+(to+t)*32-0x08000000
            if o<0 or o+32>len(rom): continue
            for y in range(8):
                for x in range(8):
                    b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                    if v==0: continue
                    dx,dy=ox+tx*8+x, oy+ty*8+y
                    if 0<=dx<W and 0<=dy<H: px[dx,dy]=P[v]
    return img
addrs=[('76',TH_BASE-2*0x800),('77',TH_BASE-1*0x800),('78',TH_BASE),('79',TH_BASE+0x800)]
S=4; sheet=Image.new('RGB',(len(addrs)*(56*S+8), 80*S+16),(0,0,0)); dr=ImageDraw.Draw(sheet)
x=0
for name,a in addrs:
    im=render(a,35,th_parts).resize((56*S,80*S),Image.NEAREST)
    sheet.paste(im,(x,16)); dr.text((x+2,2),name+' @%08X'%a,fill=(255,255,0)); x+=56*S+8
sheet.save('D:/Gba/analysis/out/thomas_exprs.png'); print(sheet.size)