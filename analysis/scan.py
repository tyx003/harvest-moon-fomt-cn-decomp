import sys, os, struct, math, json
from collections import Counter

path = sys.argv[1] if len(sys.argv) > 1 else r"D:\Gba\HMCN.gba"
d = open(path, 'rb').read()
N = len(d)
BS = 4096
nblk = N // BS

ROM_LO, ROM_HI = 0x08000000, 0x08000000 + N

def entropy(b):
    c = Counter(b)
    e = 0.0
    for v in c.values():
        p = v / len(b)
        e -= p * math.log2(p)
    return e

rows = []
for i in range(nblk):
    b = d[i*BS:(i+1)*BS]
    z = b.count(0) / BS
    f = b.count(0xFF) / BS
    pr = sum(1 for c in b if 32 <= c < 127 or c in (9,10,13)) / BS
    e = entropy(b)
    # thumb code markers
    push = 0; pop = 0; bx = 0; bl = 0
    for j in range(0, BS-1, 2):
        h = b[j] | (b[j+1] << 8)
        if 0xB400 <= h <= 0xB5FF: push += 1
        elif 0xBC00 <= h <= 0xBDFF: pop += 1
        elif h == 0x4770: bx += 1
        elif 0xF000 <= h <= 0xF7FF: bl += 1
    # arm markers
    arm = 0
    for j in range(0, BS-3, 4):
        w = struct.unpack_from('<I', b, j)[0]
        if (w >> 24) in (0xE3, 0xE5, 0xE9, 0xEB, 0xEA, 0xE1, 0xE0, 0xE2, 0xE6, 0xE7, 0xE8, 0xE4) or (w & 0x0E000000) == 0x0A000000:
            arm += 1
    # pointers
    ptr = 0
    for j in range(0, BS-3, 4):
        w = struct.unpack_from('<I', b, j)[0]
        if ROM_LO <= w < ROM_HI: ptr += 1
    rows.append(dict(off=i*BS, z=z, ff=f, pr=pr, e=e, push=push, pop=pop, bx=bx, bl=bl, arm=arm/ (BS//4), ptr=ptr/(BS//4)))

def cls(r):
    if r['z'] > 0.95: return 'ZERO'
    if r['ff'] > 0.95: return 'FF'
    code = (r['push'] + r['pop'] + 3*r['bx'] + r['bl']) / 1024.0
    if code > 0.02 and r['ptr'] < 0.02: return 'CODE'
    if r['ptr'] > 0.10: return 'PTRTBL'
    if r['pr'] > 0.55: return 'ASCII'
    if r['e'] > 7.2: return 'GFX/HI'
    return 'DATA'

for r in rows: r['c'] = cls(r)

# merge
segs = []
for r in rows:
    if segs and segs[-1]['c'] == r['c']:
        s = segs[-1]
        s['end'] = r['off'] + BS
    else:
        segs.append(dict(start=r['off'], end=r['off']+BS, c=r['c']))

print(f"{'start':>8} {'end':>8} {'size':>8}  class")
for s in segs:
    print(f"{s['start']:08X} {s['end']:08X} {s['end']-s['start']:8X}  {s['c']}")

with open(r"D:\Gba\analysis\blocks.json", 'w') as fh:
    json.dump(rows, fh)
