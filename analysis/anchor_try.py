import struct
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
LIST_BASE=0x082B494C; TILE_BASE=0x082B69B8; PAL_BASE=0x083111FC
ADDR = 0x082DBBB8
def s8(v): return v-256 if v>=128 else v
def s9(v): return v-512 if v>=256 else v
def decode(e):
    f1,f2,off,_=e; A=f1>>14; B=f2>>14
    if A==0: w=h=8<<B
    else:
        p=((B+1)>>1)+1; r2=8<<p; r0=8 if B==1 else (r2>>1)
        if A==1: h,w=r0,r2
        else: h,w=r2,r0
    return s9(f2&0x1FF), s8(f1&0xFF), w,h,off
def read_list(a):
    o=a-0x08000000; out=[]
    while len(out)<32:
        e=struct.unpack_from('<4H',rom,o+len(out)*8)
        if e[3]!=0: break
        dx,dy,w,h,off=decode(e)
        if w not in (8,16,32,64) or h not in (8,16,32,64): break
        if out and off<=out[-1][2]: break
        out.append(e)
    return out
lists=[]; a=LIST_BASE
while a<0x082C0000:
    e=read_list(a)
    if not e: break
    lists.append((a,e)); a+=len(e)*8
def pal(n):
    o=PAL_BASE+n*0x20-0x08000000
    vals=[struct.unpack_from('<H',rom,o+i*2)[0] for i in range(16)]
    def rgb(c):
        r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
        return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
    return {i:rgb(vals[i]) for i in range(16)}
def render(i, addr, palno=0):
    la,e=lists[i]; dec=[decode(x) for x in e]; P=pal(palno)
    x0=min(d[0] for d in dec); y0=min(d[1] for d in dec)
    W=max(d[0]+d[2] for d in dec)-x0; H=max(d[1]+d[3] for d in dec)-y0
    img=Image.new('RGB',(W,H),(0,255,0)); px=img.load()
    for (dx,dy,w,h,ofs) in dec:
        tw,th=w//8,h//8
        for t in range(tw*th):
            tx,ty=t%tw,t//tw; o=addr+(ofs+t)*32-0x08000000
            for y in range(8):
                for x in range(8):
                    b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                    if v==0: continue
                    X=dx-x0+tx*8+x; Y=dy-y0+ty*8+y
                    if 0<=X<W and 0<=Y<H: px[X,Y]=P[v]
    return img
cands=list(range(40,96))
S=2; COLS=8
rows=(len(cands)+COLS-1)//COLS
CW,CH=60*S,84*S
sheet=Image.new('RGB',(COLS*(CW+4), rows*(CH+14)),(0,0,0)); dr=ImageDraw.Draw(sheet)
for k,i in enumerate(cands):
    im=render(i,ADDR)
    im=im.resize((im.width*S,im.height*S),Image.NEAREST)
    X=(k%COLS)*(CW+4); Y=(k//COLS)*(CH+14)
    sheet.paste(im,(X,Y+14)); dr.text((X+2,Y),'#%d'%i,fill=(255,255,0))
sheet.save('D:/Gba/analysis/out/anchor_try2.png'); print(sheet.size)