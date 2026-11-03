import json, struct
rom = open('D:/Gba/HMCN.gba','rb').read()
pal = {int(k): tuple(v) for k,v in json.load(open('D:/Gba/analysis/out/thomas_pal.json')).items()}
def to555(c):
    r,g,b = c
    return ((r>>3)&0x1F) | (((g>>3)&0x1F)<<5) | (((b>>3)&0x1F)<<10)
target = {k: to555(v) for k,v in pal.items()}
print('目标 555:', {k:hex(v) for k,v in sorted(target.items())})
best = []
N = len(rom)
for start in range(0, N-32, 2):
    score = 0; idxs = []
    for k in range(1, 16):
        v = struct.unpack_from('<H', rom, start + (k-1)*2)[0]
        t = target.get(k+0)
        if t is None: continue
        if v == t: score += 2; idxs.append(k)
        elif abs((v&0x1F)-(t&0x1F))<=1 and abs(((v>>5)&0x1F)-((t>>5)&0x1F))<=1 and abs(((v>>10)&0x1F)-((t>>10)&0x1F))<=1: score += 1
    if score >= 14: best.append((score, start))
best.sort(reverse=True)
print('候选调色板:', len(best))
for s,o in best[:10]:
    vals = [struct.unpack_from('<H', rom, o+i*2)[0] for i in range(16)]
    print('  0x%08X score=%d  %s' % (0x08000000+o, s, [hex(v) for v in vals]))