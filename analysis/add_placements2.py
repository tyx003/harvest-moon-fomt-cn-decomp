import sys
PL = r'D:\Gba\analysis\placements.txt'
add = [
    '0x08007374 0x26DC cn:hardware_cn.o',
    '0x080321C0 0x28C0 cn:code_entities_080320DC_cn.o',
    '0x08035114 0x5524 cn:code_entities_08034CEC_cn.o',
    '0x0809BAD8 0x2234 cn:code_actor_0809BFE8_cn.o',
]
lines = [l for l in open(PL, encoding='utf-8').read().splitlines() if l.strip()]
for a in add:
    if a not in lines:
        lines.append(a)
lines.sort(key=lambda l: int(l.split()[0], 16))
pl = [(int(f[0], 16), int(f[1], 16), f[2]) for f in (l.split() for l in lines)]
bad = 0
for i, (a, s, o) in enumerate(pl):
    for b, _, o2 in pl[i+1:]:
        if b < a + s:
            print('OVERLAP', o, hex(a), hex(a+s), 'vs', o2, hex(b)); bad += 1
        break
open(PL, 'w', encoding='utf-8', newline='\n').write('\n'.join(lines) + '\n')
print('total', len(lines), 'overlaps', bad)
