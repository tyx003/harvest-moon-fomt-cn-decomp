import sys
PL = r'D:\Gba\analysis\placements.txt'
add = [
    '0x0800018C 0x154 cn:main_cn.o',
    '0x080004C4 0xD8 cn:interrupt_cn.o',
    '0x0800063C 0x1B0 cn:sram_proxy_2_cn.o',
    '0x0801002C 0x2FC cn:game_scene_cn.o',
]
lines = [l for l in open(PL, encoding='utf-8').read().splitlines() if l.strip()]
for a in add:
    if a not in lines:
        lines.append(a)
lines.sort(key=lambda l: int(l.split()[0], 16))
# 重叠检查
pl = [(int(f[0], 16), int(f[1], 16), f[2]) for f in (l.split() for l in lines)]
for i, (a, s, o) in enumerate(pl):
    for b, _, o2 in pl[i+1:]:
        if b < a + s:
            print('OVERLAP', o, hex(a), hex(a+s), 'vs', o2, hex(b))
        break
open(PL, 'w', encoding='utf-8', newline='\n').write('\n'.join(lines) + '\n')
print('total', len(lines))
