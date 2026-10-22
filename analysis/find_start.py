"""对给定 object，用滑动窗口在 CN ROM 里找它的真实起点。

用法：python find_start.py asm/game_state.o [窗口长度]
"""
import csv, os, sys

ANA = r'D:\Gba\analysis'
u = open(r'D:\Gba\ref\fomt\baserom.gba', 'rb').read()
c = open(r'D:\Gba\HMCN.gba', 'rb').read()

obj = sys.argv[1]
win = int(sys.argv[2]) if len(sys.argv) > 2 else 64

row = None
for r in csv.DictReader(open(os.path.join(ANA, 'cn_obj_match.csv'), encoding='utf-8')):
    if r['obj'].replace('\\', '/') == obj:
        row = r
        break
assert row, obj
us = int(row['us_start'], 16) - 0x08000000
size = int(row['us_size'])

pat = u[us:us + win]
best = []
for off in range(0xC0, 0xE7A40 - win, 2):
    m = 0
    for i in range(win):
        if c[off + i] == pat[i]:
            m += 1
        elif m + (win - i) <= best[-1][0] if best else 0:
            break
    best.append((m, off))
best.sort(reverse=True)
seen = []
print('object %s  us=0x%06X size=%d window=%d' % (obj, us, size, win))
for m, off in best[:6]:
    if any(abs(off - s) < 0x40 for s in seen):
        continue
    seen.append(off)
    print('  0x%08X  match %d/%d (%.2f)  (CN 地址)' % (0x08000000 + off, m, win, m / win))
