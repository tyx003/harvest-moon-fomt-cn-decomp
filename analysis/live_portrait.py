import struct
from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
LIST=0x082B571C; TSRC=0x082DDE38; TLEN=0x940; PSRC=0x0831153C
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
e=read_list(LIST); dec=[decode(x) for x in e]
print('精灵表 0x%08X: %d 项' % (LIST,len(dec)))
print('  offsets:', [hex(d[4]) for d in dec])
print('  pieces:', [(d[0],d[1],d[2],d[3]) for d in dec])
nt=max(d[4]+(d[2]//8)*(d[3]//8) for d in dec)
print('  需要 %d tile, 实际长度 %d tile' % (nt, TLEN//32))
# 调色板
o=PSRC-0x08000000
vals=[struct.unpack_from('<H',rom,o+i*2)[0] for i in range(16)]
def rgb(c):
    r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
    return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
P={i:rgb(vals[i]) for i in range(16)}; P[0]=(0,255,0)
x0=min(d[0] for d in dec); y0=min(d[1] for d in dec)
W=max(d[0]+d[2] for d in dec)-x0; H=max(d[1]+d[3] for d in dec)-y0
img=Image.new('RGB',(W,H),(0,255,0)); px=img.load()
for (dx,dy,w,h,ofs) in dec:
    tw,th=w//8,h//8
    for t in range(tw*th):
        tx,ty=t%tw,t//tw; o=TSRC+(ofs+t)*32-0x08000000
        for y in range(8):
            for x in range(8):
                b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                if v==0: continue
                X=dx-x0+tx*8+x; Y=dy-y0+ty*8+y
                if 0<=X<W and 0<=Y<H: px[X,Y]=P[v]
img=img.resize((W*5,H*5),Image.NEAREST)
img.save('D:/Gba/analysis/out/live_portrait.png'); print('saved', img.size)