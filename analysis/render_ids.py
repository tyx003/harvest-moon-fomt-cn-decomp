import struct
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
B1=0x082B3DC8; LISTS=0x082B494C; TILES=0x082B69B8; PALS=0x083111FC
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def rec(pid):
    a=B1+pid*16
    return dict(list_ent=u16(a+2), ntiles=u16(a+4), tile0=u16(a+6), pal=u16(a+10))
def s8(v): return v-256 if v>=128 else v
def s9(v): return v-512 if v>=256 else v
def dec1(f1,f2,off):
    A=f1>>14; B=f2>>14
    if A==0: w=h=8<<B
    else:
        p=((B+1)>>1)+1; r2=8<<p; r0=8 if B==1 else (r2>>1)
        if A==1: h,w=r0,r2
        else: h,w=r2,r0
    return s9(f2&0x1FF), s8(f1&0xFF), w,h,off
def read_entries(start):
    out=[]
    o=start-0x08000000
    while len(out)<32:
        f1,f2,off,f4=struct.unpack_from('<4H',rom,o+len(out)*8)
        if f4!=0: break
        dx,dy,w,h,oo=dec1(f1,f2,off)
        if w not in (8,16,32,64) or h not in (8,16,32,64): break
        if out and off<=out[-1][2]: break
        out.append((f1,f2,off))
    return out
def pal(n):
    o=PALS+n*0x20-0x08000000
    vals=[struct.unpack_from('<H',rom,o+i*2)[0] for i in range(16)]
    def rgb(c):
        r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
        return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
    return {i:rgb(vals[i]) for i in range(16)}
def render(pid,S=3):
    r=rec(pid)
    ents=read_entries(LISTS+r['list_ent']*8)
    dec=[dec1(*e) for e in ents]
    x0=min(d[0] for d in dec); y0=min(d[1] for d in dec)
    W=max(d[0]+d[2] for d in dec)-x0; H=max(d[1]+d[3] for d in dec)-y0
    P=pal(r['pal']); addr=TILES+r['tile0']*32
    img=Image.new('RGB',(W,H),(0,255,0)); px=img.load()
    for (dx,dy,w,h,ofs) in dec:
        tw,th=w//8,h//8
        for t in range(tw*th):
            tx,ty=t%tw,t//tw; o=addr+(ofs+t)*32-0x08000000
            if o<0 or o+32>len(rom): continue
            for y in range(8):
                for x in range(8):
                    b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                    if v==0: continue
                    X=dx-x0+tx*8+x; Y=dy-y0+ty*8+y
                    if 0<=X<W and 0<=Y<H: px[X,Y]=P[v]
    return img.resize((W*S,H*S),Image.NEAREST)
ids=list(range(0,16))
ims=[(i,render(i)) for i in ids]
COLS=8; rows=(len(ims)+COLS-1)//COLS
CW=max(im.width for _,im in ims)+6; CH=max(im.height for _,im in ims)+16
sheet=Image.new('RGB',(COLS*CW, rows*CH),(0,0,0)); dr=ImageDraw.Draw(sheet)
for k,(i,im) in enumerate(ims):
    x=(k%COLS)*CW; y=(k//COLS)*CH
    sheet.paste(im,(x,y+16)); dr.text((x+2,y),'id %d'%i,fill=(255,255,0))
sheet.save('D:/Gba/analysis/out/ids_0_15.png'); print(sheet.size)