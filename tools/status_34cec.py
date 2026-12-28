"""code_entities_08034CEC 区域状态统计。"""
import re
import struct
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

print('code_entities_08034CEC（0x08035114..0x%08X）' % HI)
print('  已转 C++ : %3d 个' % len(cc))
print('  仍是 .s  : %3d 个' % len(ss))
print('  合计     : %3d 个' % len(allf))
print()

def size_of(a):
    i = allf.index(a)
    return (allf[i + 1] if i + 1 < len(allf) else HI) - a

ccb = sum(size_of(a) for a in cc)
ssb = sum(size_of(a) for a in ss)
print('  字节: C++ %d / 剩余 %d / 合计 %d （完成 %.1f%%）'
      % (ccb, ssb, ccb + ssb, 100.0 * ccb / (ccb + ssb)))
print()
print('=== 剩余 %d 个（按地址） ===' % len(ss))
for a in ss:
    print('  0x%08X  %4d 字节' % (a, size_of(a)))
print()
print('剩余合计 %d 字节，平均 %d 字节' % (ssb, ssb // len(ss) if ss else 0))
