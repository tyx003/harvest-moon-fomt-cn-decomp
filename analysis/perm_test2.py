import struct, itertools, numpy as np
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
POOL = 0x082C86D8; W,H = 56,80
POS = [(24,48,32,32),(0,0,32,16),(32,0,16,16),(0,48,16,32),(16,48,8,32),(0,16,32,32),(32,16,16,32)]
RANGES = [(0,16),(16,8),(24,4),(28,8),(36,4),(40,16),(56,8)]
def piece(idx, tofs, w, h):
    tw,th = w//8, h//8
    a = np.zeros((h,w), dtype=np.int16)
    base = POOL + idx*0x800 - 0x08000000
    for t in range(tw*th):
        tx,ty = t%tw, t//tw
        o = base + (tofs+t)*32
        for yy in range(8):
            for xx in range(8):
                b = rom[o+yy*4+xx//2]
                a[ty*8+yy, tx*8+xx] = (b>>4) if xx&1 else (b&0xF)
    return a
sizes_pos = [w//8*(h//8) for (x,y,w,h) in POS]
groups = {}
for i,s in enumerate(sizes_pos): groups.setdefault(s, []).append(i)
rng_idx = {16:[0,5], 8:[1,3,6], 4:[2,4]}
def combos():
    perms = [list(itertools.permutations(rng_idx[s])) for s in (4,8,16)]
    for p4,p8,p16 in itertools.product(*perms):
        a=[None]*7
        for k,i in enumerate(groups[4]): a[i]=p4[k]
        for k,i in enumerate(groups[8]): a[i]=p8[k]
        for k,i in enumerate(groups[16]): a[i]=p16[k]
        yield a
def seam(g):
    return (np.abs(np.diff(g,axis=1)).mean() + np.abs(np.diff(g,axis=0)).mean())/2
def assemble(idx, assign):
    g = np.zeros((H,W), dtype=np.int16)
    cache = {}
    for pi,ri in enumerate(assign):
        x,y,w,h = POS[pi]
        if ri not in cache: cache[ri] = piece(idx, RANGES[ri][0], w, h)
        g[y:y+h, x:x+w] = cache[ri]
    return g
results = {}
for idx in range(80, 92):
    best=None
    for assign in combos():
        g = assemble(idx, assign); s = seam(g)
        if best is None or s < best[0]: best = (s, assign)
    results[idx] = best
    print('block %d: best seam %.2f assign %s' % (idx, best[0], best[1]))
np.save('D:/Gba/analysis/out/assigns.npy', np.array([results[i][1] for i in range(80,92)]))