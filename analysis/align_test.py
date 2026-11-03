import struct
rom = open('D:/Gba/HMCN.gba','rb').read()
LIST_BASE = 0x082B494C; TILE_BASE = 0x082B69B8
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
lists=[]; a=LIST_BASE
while a < 0x082C0000:
    e=read_list(a)
    if not e: break
    lists.append((a,e)); a += len(e)*8
sizes=[max(o+(w//8)*(h//8) for dx,dy,w,h,o in [decode(x) for x in e]) for la,e in lists]
targets={96:7273, 103:7850}
for A in (0x20,0x40,0x80,0x100,0x200,0x400,0x800,0x1000):
    addr=TILE_BASE; marks={}
    for i,s in enumerate(sizes):
        marks[i]=(addr-TILE_BASE)//32
        addr += s*32
        addr = (addr + A - 1) // A * A
    res=' '.join('#%d %+d' % (i, marks[i]-t) for i,t in targets.items())
    print('对齐 0x%04X : %s' % (A,res))