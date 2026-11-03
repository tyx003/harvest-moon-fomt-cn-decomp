import struct, itertools
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
POOL = 0x082C86D8
# (x, y, w, h) 来自爱丽 OAM，去掉杂项
POS = [(24,48,32,32),(0,0,32,16),(32,0,16,16),(0,48,16,32),(16,48,8,32),(0,16,32,32),(32,16,16,32)]
RANGES = [(0,16),(16,8),(24,4),(28,8),(36,4),(40,16),(56,8)]
W,H = 56,80
def build(idx, assign):
    grid = [[0]*W for _ in range(H)]
    base = POOL + idx*0x800 - 0x08000000
    for pi,(rng,pos) in enumerate(zip(RANGES, assign)):
        _,(x,y,w,h) = 0, POS[pi]
        tofs,ntiles = rng
        tw,th = w//8, h//8
        for t in range(tw*th):
            tx,ty = t%tw, t//tw
            o = base + (tofs+t)*32
            for yy in range(8):
                for xx in range(8):
                    b = rom[o+yy*4+xx//2]
                    v = (b>>4) if xx&1 else (b&0xF)
                    grid[y+ty*8+yy][x+tx*8+xx] = v
    return grid
def seam(g):
    e=0; n=0
    for y in range(H):
        for x in range(W-1):
            e += abs(g[y][x]-g[y][x+1]); n+=1
    for y in range(H-1):
        for x in range(W):
            e += abs(g[y][x]-g[y+1][x]); n+=1
    return e/n
# 位置按 tile 数分组: 16,8,4,8,4,16,8
sizes=[w//8*(h//8) for (x,y,w,h) in POS]
idx16=[i for i,s in enumerate(sizes) if s==16]
idx8=[i for i,s in enumerate(sizes) if s==8]
idx4=[i for i,s in enumerate(sizes) if s==4]
def gen():
    for p16 in itertools.permutations(idx16):
        for p8 in itertools.permutations(idx8):
            for p4 in itertools.permutations(idx4):
                a=[None]*7
                for k,i in enumerate(p16): a[i]=16-k
                for k,i in enumerate(p8): a[i]=8-k
                for k,i in enumerate(p4): a[i]=4-k
                yield [RANGES[i] for i in a]
best=None
for idx in (82,84,86):
    bb=None
    for assign in gen():
        g=build(idx, assign); s=seam(g)
        if bb is None or s<bb[0]: bb=(s,assign)
    print('block %d 最优接缝 %.3f' % (idx, bb[0]))
    if best is None: best=bb
print('done')