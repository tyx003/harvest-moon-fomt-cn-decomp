import struct, math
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
sizes=[]
for la,e in lists:
    dec=[decode(x) for x in e]
    sizes.append(max(o+(w//8)*(h//8) for dx,dy,w,h,o in dec))
target97 = (0x082F06D8-TILE_BASE)//32
target103 = (0x082F3EF8-TILE_BASE)//32
print('目标: #97 ->', target97, ' #103 ->', target103)
print()
print('裸累加:', sum(sizes[:97]), sum(sizes[:103]))
for pad in (2,4,8,16,32,64,128):
    c=sum(math.ceil(s/pad)*pad for s in sizes[:97])
    d=sum(math.ceil(s/pad)*pad for s in sizes[:103])
    print('  对齐到 %3d: #97 %5d (差 %+d)   #103 %5d (差 %+d)' % (pad,c,c-target97,d,d-target103))