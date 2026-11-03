import struct, numpy as np
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
LIST_BASE=0x082B494C; TILE_BASE=0x082B69B8; PAL_BASE=0x083111FC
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
def prep(i):
    dec=[decode(x) for x in lists[i][1]]
    x0=min(d[0] for d in dec); y0=min(d[1] for d in dec)
    W=max(d[0]+d[2] for d in dec)-x0; H=max(d[1]+d[3] for d in dec)-y0
    return dec,x0,y0,W,H
def grid(dec,x0,y0,W,H,addr):
    g=np.zeros((H,W),dtype=np.int16)
    for (dx,dy,w,h,ofs) in dec:
        tw,th=w//8,h//8
        for t in range(tw*th):
            tx,ty=t%tw,t//tw; o=addr+(ofs+t)*32-0x08000000
            for yy in range(8):
                for xx in range(8):
                    b=rom[o+yy*4+xx//2]
                    g[dy-y0+ty*8+yy, dx-x0+tx*8+xx]=(b>>4) if xx&1 else (b&0xF)
    return g
def pal(n):
    o=PAL_BASE+n*0x20-0x08000000
    vals=[struct.unpack_from('<H',rom,o+i*2)[0] for i in range(16)]
    def rgb(c):
        r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
        return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
    return {i:rgb(vals[i]) for i in range(16)}
dec,x0,y0,W,H=prep(9)
g=grid(dec,x0,y0,W,H,TILE_BASE+726*32)
def skin(c):
    r,gg,b=c
    return r>190 and 110<gg<230 and 80<b<200 and r>gg>b
res=[]
for n in range(52):
    P=pal(n)
    cnt=0; tot=0
    for y in range(H):
        for x in range(W):
            v=g[y,x]
            if v==0: continue
            tot+=1
            if skin(P[v]): cnt+=1
    res.append((cnt/max(tot,1),n))
res.sort(reverse=True)
print('#9 调色板打分（肤色占比）:')
for s,n in res[:6]: print('   pal %2d  skin=%.2f' % (n,s))
print()
for _,n in res[:4]:
    P=pal(n); img=Image.new('RGB',(W,H),(0,255,0)); px=img.load()
    for y in range(H):
        for x in range(W):
            v=g[y,x]
            if v: px[x,y]=P[v]
    img.resize((W*3,H*3),Image.NEAREST).save('D:/Gba/analysis/out/p9_pal_%d.png'%n)
print('saved candidates')