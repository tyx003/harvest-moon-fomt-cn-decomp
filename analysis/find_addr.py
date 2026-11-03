import struct, numpy as np
from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
def s8(v): return v-256 if v>=128 else v
def s9(v): return v-512 if v>=256 else v
def decode(e):
    f1,f2,off,_ = e
    A = f1 >> 14; B = f2 >> 14
    if A == 0: w = h = 8 << B
    else:
        p = ((B+1) >> 1) + 1; r2 = 8 << p
        r0 = 8 if B == 1 else (r2 >> 1)
        if A == 1: h, w = r0, r2
        else:      h, w = r2, r0
    return s9(f2&0x1FF), s8(f1&0xFF), w, h, off
def read_list(a):
    o = a - 0x08000000; out = []
    while len(out) < 32:
        e = struct.unpack_from('<4H', rom, o + len(out)*8)
        if e[3] != 0: break
        dx,dy,w,h,off = decode(e)
        if w not in (8,16,32,64) or h not in (8,16,32,64): break
        if out and off <= out[-1][2]: break
        out.append(e)
    return out
la = 0x082B4A2C
dec = [decode(x) for x in read_list(la)]
x0=min(d[0] for d in dec); y0=min(d[1] for d in dec)
W=max(d[0]+d[2] for d in dec)-x0; H=max(d[1]+d[3] for d in dec)-y0
print('布局: %d 块, 画布 %dx%d' % (len(dec), W, H))
def assemble(addr):
    g=np.zeros((H,W),dtype=np.int16)
    for (dx,dy,w,h,ofs) in dec:
        tw,th=w//8,h//8
        for t in range(tw*th):
            tx,ty=t%tw,t//tw; o=addr+(ofs+t)*32-0x08000000
            if o<0 or o+32>len(rom): return None
            for yy in range(8):
                for xx in range(8):
                    b=rom[o+yy*4+xx//2]
                    g[dy-y0+ty*8+yy, dx-x0+tx*8+xx]=(b>>4) if xx&1 else (b&0xF)
    return g
def seam(g):
    return (np.abs(np.diff(g,axis=1)).mean()+np.abs(np.diff(g,axis=0)).mean())/2
best=[]
start = 0x082B69B8 + 200*32
for off in range(0, 0x6000, 32):
    a = start + off
    g = assemble(a)
    if g is None: break
    best.append((seam(g), a))
best.sort()
print('接缝最低的 8 个候选地址:')
for s,a in best[:8]:
    print('  0x%08X  seam=%.3f' % (a,s))