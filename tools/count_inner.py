"""统计剩余 36 个切片内部实际有几个函数（push-lr 起点 + bx 结尾）。"""
import re
import sys
from pathlib import Path

sys.stdout.reconfigure(encoding='utf-8')
sys.path.insert(0, r'D:\Gba\analysis')
from hm.arm import decode_thumb

R = Path(r'D:\Gba')
SRC = R / 'src/code_entities_08034CEC'
rom = (R / 'recon/fomt_cn/rom/HMCN_original.gba').read_bytes()
HI = 0x0803A638


class S:
    def __init__(self, d):
        self.data = d

    def has(self, a, n):
        return 0 <= a and a + n <= len(self.data)

    def bytes_at(self, a, n):
        return self.data[a:a + n]

    def u16(self, a):
        return self.data[a] | (self.data[a + 1] << 8)


sh = S(rom)
cc = sorted(int(p.stem[2:], 16) for p in SRC.glob('f_*.cc'))
ss = sorted(int(p.stem[2:], 16) for p in SRC.glob('f_*.s'))
allf = sorted(set(cc) | set(ss))


def size_of(a):
    i = allf.index(a)
    return (allf[i + 1] if i + 1 < len(allf) else HI) - a


print('%-12s %6s %5s  %s' % ('切片', '字节', '函数数', '内部函数起点'))
tot_fn = 0
for a in ss:
    sz = size_of(a)
    off = a - 0x08000000
    starts = [a]
    for k in range(2, sz - 1, 2):
        h = rom[off + k] | (rom[off + k + 1] << 8)
        if (h & 0xFF00) == 0xB500 and (h & 0x0100):
            starts.append(a + k)
    # 用 bx 结尾再核一遍
    bs = []
    n = 0
    o = off
    while n < sz:
        try:
            l, t = decode_thumb(sh, o)
        except Exception:
            o += 2; n += 2; continue
        n += l
        if t.startswith('bx '):
            bs.append(o + 0x08000000 - 0x08000000 + n + a - (a - 0x08000000) - off + a)
            bs[-1] = a + n
        o += l
    inner = [b for b in starts if b != a]
    tot_fn += len(starts)
    print('0x%08X %6d %5d  %s' % (a, sz, len(starts),
          ' '.join('%X' % (b & 0xFFFFF) for b in inner[:8]) + ('…' if len(inner) > 8 else '')))

print()
print('36 个切片合计含 %d 个函数（含切片首函数）' % tot_fn)
print('平均每函数 %.0f 字节' % (sum(size_of(a) for a in ss) / tot_fn))
big = [a for a in ss if size_of(a) > 400]
print('切片 >400 字节的: %d 个，合计 %d 字节' % (len(big), sum(size_of(a) for a in big)))
