import struct
from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
vram = open('D:/Gba/mGBA-0.10.3-win64/爱丽 0x6','rb').read()
palraw = open('D:/Gba/mGBA-0.10.3-win64/爱丽 pal.pal','rb').read()[24:]
oam = open('D:/Gba/mGBA-0.10.3-win64/爱丽0x7','rb').read()
SIZES = {0:[(8,8),(16,16),(32,32),(64,64)],1:[(16,8),(32,8),(32,16),(64,32)],2:[(8,16),(8,32),(16,32),(32,64)]}
entries=[]
for i in range(128):
    a0,a1,a2,a3 = struct.unpack_from('<HHHH', oam, i*8)
    if ((a2>>12)&0xF)!=14: continue
    sh=(a0>>14)&3; sz=(a1>>14)&3
    if sh==3: continue
    w,h=SIZES[sh][sz]
    entries.append((a1&0x1FF,a0&0xFF,w,h,a2&0x3FF))
objs=vram[0x10000:0x18000]
def bgr555_rgb(c):
    r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
    return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
def render(pal, path):
    X0=min(e[0] for e in entries); Y0=min(e[1] for e in entries)
    W=max(e[0]+e[2] for e in entries)-X0; H=max(e[1]+e[3] for e in entries)-Y0
    img=Image.new('RGB',(W,H),(0,255,0)); px=img.load()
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
    img.resize((W*4,H*4),Image.NEAREST).save(path); print(path)
# A: 4 字节步长，低 u16 当 BGR555，bank14
palA = {i: bgr555_rgb(struct.unpack_from('<H',palraw,(14*16+i)*4)[0]) for i in range(16)}; palA[0]=(0,255,0)
# B: 4 字节 = RGB888 + pad，bank14
palB = {}
for i in range(16):
    o=(14*16+i)*4; palB[i]=(palraw[o],palraw[o+1],palraw[o+2])
palB[0]=(0,255,0)
# C: 2 字节步长，bank 480（BG+OBJ 512 色解释）
palC = {i: bgr555_rgb(struct.unpack_from('<H',palraw,(480+i)*2)[0]) for i in range(16)}; palC[0]=(0,255,0)
print('A:',[palA[i] for i in range(1,6)])
print('B:',[palB[i] for i in range(1,6)])
print('C:',[palC[i] for i in range(1,6)])
render(palA,'D:/Gba/analysis/out/elli_palA.png')
render(palB,'D:/Gba/analysis/out/elli_palB.png')
render(palC,'D:/Gba/analysis/out/elli_palC.png')