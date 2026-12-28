"""汇报 code_entities_08034CEC 的收尾进度。"""
import re
import sys
from pathlib import Path

sys.stdout.reconfigure(encoding='utf-8')
R = Path(r'D:\Gba')
SRC = R / 'src/code_entities_08034CEC'
rom = (R / 'recon/fomt_cn/rom/HMCN_original.gba').read_bytes()
HI = 0x0803A638

cc = sorted(int(p.stem[2:], 16) for p in SRC.glob('f_*.cc'))
ss = sorted(int(p.stem[2:], 16) for p in SRC.glob('f_*.s'))
allf = sorted(set(cc) | set(ss))


def size_of(a):
    i = allf.index(a)
    return (allf[i + 1] if i + 1 < len(allf) else HI) - a


ccb = sum(size_of(a) for a in cc)
ssb = sum(size_of(a) for a in ss)
print('code_entities_08034CEC（0x08035114..0x0803A638，21,796 字节）')
print('  切片 %d 个：C++ %d，汇编 %d' % (len(allf), len(cc), len(ss)))
print('  字节：C++ %d（%.1f%%），汇编 %d' % (ccb, 100.0 * ccb / (ccb + ssb), ssb))
print()

# 哪些批次试过哪些地址
tried = {}
for d in sorted((R / 'analysis/out/try').glob('c34*')):
    for p in d.rglob('f_*.cc'):
        m = re.match(r'f_([0-9A-F]{8})', p.stem)
        if m:
            tried.setdefault(int(m.group(1), 16), set()).add(d.name)
for d in sorted((R / 'analysis/out/try').glob('b[1-6]')):
    for p in d.rglob('f_*.cc'):
        m = re.match(r'f_([0-9A-F]{8})', p.stem)
        if m:
            tried.setdefault(int(m.group(1), 16), set()).add(d.name)

print('=== 剩余 %d 个（按地址） ===' % len(ss))
print('%-12s %6s  %s' % ('地址', '字节', '试过的批次'))
dead = 0
for a in ss:
    t = ','.join(sorted(tried.get(a, []))) or '**未试过**'
    print('0x%08X %6d  %s' % (a, size_of(a), t))

print()
untried = [a for a in ss if a not in tried]
print('未试过的: %d 个，合计 %d 字节' % (len(untried), sum(size_of(a) for a in untried)))
triedc = [a for a in ss if a in tried]
print('试过的  : %d 个，合计 %d 字节' % (len(triedc), sum(size_of(a) for a in triedc)))
