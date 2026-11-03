import json, struct
from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
vram = open('D:/Gba/mGBA-0.10.3-win64/爱丽 0x6','rb').read()
PALADDR = 0x0831165C
o = PALADDR-0x08000000
vals = [struct.unpack_from('<H', rom, o+i*2)[0] for i in range(16)]
def rgb(c):
    r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
    return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
pal = {i: rgb(vals[i]) for i in range(16)}
pal[0] = (0,255,0)
print('palette:', [(i,hex(vals[i])) for i in range(16)])
SIZES = {0:[(8,8),(16,16),(32,32),(64,64)],1:[(16,8),(32,8),(32,16),(64,32)],2:[(8,16),(8,32),(16,32),(32,64)]}
oam = open('D:/Gba/mGBA-0.10.3-win64/爱丽0x7','rb').read()
entries=[]
for i in range(128):
    a0,a1,a2,a3 = struct.unpack_from('<HHHH', oam, i*8)
    if ((a2>>12)&0xF) != 14: continue
    sh=(a0>>14)&3; sz=(a1>>14)&3
    if sh==3: continue
    w,h = SIZES[sh][sz]
    entries.append((a1&0x1FF, a0&0xFF, w,h, a2&0x3FF))
X0=min(e[0] for e in entries); Y0=min(e[1] for e in entries)
W=max(e[0]+e[2] for e in entries)-X0; H=max(e[1]+e[3] for e in entries)-Y0
objs = vram[0x10000:0x18000]
img = Image.new('RGB',(W,H),(0,255,0)); px = img.load()
for (sx,sy,w,h,tile) in entries:
    tw,th=w//8,h//8
    for t in range(tw*th):
        tx,ty=t%tw,t//tw; oo=(tile+t)*32
        for y in range(8):
            for x in range(8):
                b=objs[oo+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                if v==0: continue
                dx,dy=sx-X0+tx*8+x, sy-Y0+ty*8+y
                if 0<=dx<W and 0<=dy<H: px[dx,dy]=pal[v]
img=img.resize((W*5,H*5),Image.NEAREST)
img.save('D:/Gba/analysis/out/elli_v2.png'); print('saved', img.size)
# 找调色板阵列边界
def is_pal(a):
    oo=a-0x08000000
    if oo<0 or oo+32>len(rom): return False
    return struct.unpack_from('<H',rom,oo+2)[0] != 0 and struct.unpack_from('<H',rom,oo)[0] in (0x03E0,0x0000,0x7FFF,0x0C1F,0x2E63)
s=PALADDR
while is_pal(s-0x20): s-=0x20
e=PALADDR
while is_pal(e+0x20): e+=0x20
print('调色板阵列: 0x%08X .. 0x%08X 共 %d 个' % (s,e,(e-s)//0x20+1))
print('本调色板是第 %d 个' % ((PALADDR-s)//0x20))