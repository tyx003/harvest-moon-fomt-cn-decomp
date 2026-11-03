import struct, itertools
import numpy as np
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
PALBASE = 0x083111FC
def pal(n):
    o = PALBASE + n*0x20 - 0x08000000
    vals=[struct.unpack_from('<H',rom,o+i*2)[0] for i in range(16)]
    def rgb(c):
        r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
        return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
    return {i:rgb(vals[i]) for i in range(16)}
# 托马斯的 5 块: (x,y,w,h,tileofs)
BASE_PARTS=[(0,48,32,32,0),(32,48,32,32,16),(16,0,32,16,32),(8,16,32,32,40),(40,16,16,32,56)]
def piece(addr, tofs, w, h):
    tw,th=w//8,h//8
    a=np.zeros((h,w),dtype=np.int16)
    base=addr-0x08000000
    for t in range(tw*th):
        tx,ty=t%tw,t//tw; o=base+(tofs+t)*32
        for yy in range(8):
            for xx in range(8):
                b=rom[o+yy*4+xx//2]
                a[ty*8+yy,tx*8+xx]=(b>>4) if xx&1 else (b&0xF)
    return a
W,H=104,112
def assemble(addr, parts, dxs):
    g=np.zeros((H,W),dtype=np.int16)
    for (x,y,w,h,to),dx,dy in zip(parts,dxs[0],dxs[1]):
        p=piece(addr,to,w,h)
        X=x+8+dx; Y=y+8+dy
        g[Y:Y+h, X:X+w]=p
    return g
def seam(g):
    dx=np.abs(np.diff(g,axis=1)); dy=np.abs(np.diff(g,axis=0))
    return dx.mean()+dy.mean()
cand=[-8,0,8]
for addr,label in ((0x082EF6D8,'block78'),(0x082EFED8,'block79')):
    best=None
    for dxs in itertools.product(cand, repeat=5):
        for dys in [(0,0,0,0,0)]:
            g=assemble(addr,BASE_PARTS,(dxs,dys))
            s=seam(g)
            if best is None or s<best[0]: best=(s,dxs,dys)
    print('%s 最优 seam=%.3f dx=%s' % (label,best[0],best[1]))