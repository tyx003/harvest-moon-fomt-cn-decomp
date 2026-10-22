import struct, sys, json

path = r'D:\Gba\HMCN.gba'
d = open(path, 'rb').read()
N = len(d)
BASE = 0x08000000

def u16(o): return d[o] | (d[o+1] << 8)
def u32(o): return struct.unpack_from('<I', d, o)[0]

# --- collect Thumb BL targets ---
bl_targets = set()
for a in range(0, N - 3, 2):
    h1 = u16(a); h2 = u16(a+2)
    if (h1 & 0xF800) == 0xF000 and (h2 & 0xF800) == 0xF800:
        s = (h1 >> 10) & 1
        j1 = (h2 >> 13) & 1
        j2 = (h2 >> 11) & 1
        imm10 = h1 & 0x3FF
        imm11 = h2 & 0x7FF
        i1 = 1 - (j1 ^ s); i2 = 1 - (j2 ^ s)
        off = (s << 24) | (i1 << 23) | (i2 << 22) | (imm10 << 12) | (imm11 << 1)
        if s: off -= 1 << 25
        tgt = a + 4 + off
        if 0 <= tgt < N:
            bl_targets.add(tgt)

# --- ARM BL targets ---
for a in range(0, N - 3, 4):
    w = u32(a)
    if (w & 0x0F000000) == 0x0B000000:
        off = w & 0xFFFFFF
        if off & 0x800000: off -= 0x1000000
        tgt = a + 8 + off*4
        if 0 <= tgt < N:
            bl_targets.add(tgt)

# --- prologue scan ---
def prev_is_boundary(a):
    if a == 0: return True
    p = a - 2
    h = u16(p)
    if h == 0x0000 or h == 0x46C0: return True
    if 0xBC00 <= h <= 0xBDFF: return True   # pop
    if h == 0x4770: return True             # bx lr
    if 0xB580 <= h <= 0xB5FF: return True   # another push (prev function start)
    if (h & 0xF800) == 0xE000: return True  # b
    return False

prologues = []
for a in range(0, N-1, 2):
    h = u16(a)
    if 0xB400 <= h <= 0xB5FF and (h & 0x0100):  # push with lr? bit 8 = lr in push list
        if prev_is_boundary(a) or (a in bl_targets):
            prologues.append(a)
    elif h == 0x46C0 or h == 0x0000:
        pass

starts = sorted(set(prologues) | bl_targets | {0xC0})
print('bl targets', len(bl_targets), 'prologues', len(prologues), 'union', len(starts))
# histogram
from collections import Counter
c = Counter((s // 0x10000) * 0x10000 for s in starts)
for k in sorted(c):
    print(f"{k:06X} {c[k]}")
json.dump([s for s in starts if s < 0x200000], open(r'D:\Gba\analysis\starts.json','w'))
