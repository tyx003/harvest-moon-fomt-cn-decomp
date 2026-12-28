"""独立复核：长度按「到 bx 结尾并 2 字节对齐」算，掩掉 bl 后逐字节比对。"""
import re
import struct
import subprocess
import sys
from pathlib import Path

sys.stdout.reconfigure(encoding='utf-8')
sys.path.insert(0, r'D:\Gba\analysis')
from hm.arm import decode_thumb

R = Path(r'D:\Gba')
WORK = R / 'analysis/out/work_verify'
WORK.mkdir(parents=True, exist_ok=True)
ROM = (R / 'recon/fomt_cn/rom/HMCN_original.gba').read_bytes()


class S:
    def __init__(self, d):
        self.data = d

    def has(self, a, n):
        return 0 <= a and a + n <= len(self.data)

    def bytes_at(self, a, n):
        return self.data[a:a + n]

    def u16(self, a):
        return self.data[a] | (self.data[a + 1] << 8)


sh = S(ROM)
INCS = ['-I', str(R / 'vendor/agbcc/include'), '-I', str(R / 'vendor/libagbc++'),
        '-I', str(R / 'vendor/libsix/include'), '-iquote', str(R),
        '-iquote', str(R / 'include'), '-Wno-trigraphs', '-fno-exceptions']
FLAGS = ['-quiet', '-fno-exceptions', '-fno-rtti', '-fvtable-thunks', '-g',
         '-mthumb-interwork', '-Wimplicit', '-Wparentheses', '-O2', '-fhex-asm']
AGBCP = str(R / 'vendor/agbcc/bin/agbcp.exe')

found = {}
for base in ('bh1', 'bh2', 'bh3', 'bh4', 'bh5'):
    for p in sorted((R / 'analysis/out/try' / base / 'clean').glob('func_*.cc')):
        m = re.search(r'func_([0-9A-F]{8})', p.stem)
        if m:
            found[int(m.group(1), 16)] = p

DESC = [0x080F12DC, 0x080F181C, 0x080F2068, 0x080F221C, 0x080F2354, 0x080F261C,
        0x080F286C, 0x080F2C14, 0x080F2C64, 0x080F2E40, 0x080F3834, 0x080F3B4C,
        0x080F3C38, 0x080F41D0, 0x080F421C, 0x080F45D0, 0x080F4D9C, 0x080F51D8,
        0x080F5228, 0x080F55F0, 0x080F5A58, 0x080F5BCC, 0x080F5F20, 0x080F636C,
        0x080F63A8, 0x080F6644, 0x080F6854, 0x080F6AF0, 0x080F7058, 0x080F739C,
        0x080F7A18, 0x080F7ED4]


def w(a):
    return struct.unpack_from('<I', ROM, a - 0x08000000)[0]


fns = sorted(set(w(d) & ~1 for d in DESC))


def func_len(a):
    off = a - 0x08000000
    n = 0
    while n < 900:
        sz, t = decode_thumb(sh, off + n)
        n += sz
        if t.startswith('bx '):
            break
    return n   # 只比到 bx 结尾，不含尾部对齐填充


ok = 0
bad = []
for fn in fns:
    if fn not in found:
        continue
    size = func_len(fn)
    src = found[fn]
    ii = WORK / 'a.i'
    ss = WORK / 'a.s'
    oo = WORK / 'a.o'
    bb = WORK / 'a.bin'
    r1 = subprocess.run(['arm-none-eabi-cpp'] + INCS + [str(src)],
                        capture_output=True, text=True, errors='replace')
    if r1.returncode != 0:
        bad.append((fn, 'cpp: ' + (r1.stderr or '')[:100]))
        continue
    r2 = subprocess.run([AGBCP] + FLAGS + ['-o', str(ss)], input=r1.stdout,
                        capture_output=True, text=True, errors='replace')
    if r2.returncode != 0:
        bad.append((fn, 'agbcp: ' + (r2.stderr or '')[:100]))
        continue
    ss.write_text(ss.read_text(encoding='utf-8', errors='replace') + '\n    .align 2, 0\n', encoding='utf-8')
    subprocess.run(['arm-none-eabi-as', '-mcpu=arm7tdmi', str(ss), '-o', str(oo)],
                   capture_output=True)
    subprocess.run(['arm-none-eabi-objcopy', '-O', 'binary', '--only-section=.text',
                    str(oo), str(bb)], capture_output=True)
    got = bb.read_bytes()[:size]
    want = ROM[fn - 0x08000000: fn - 0x08000000 + size]
    if len(got) < size:
        bad.append((fn, '长度 %d < %d' % (len(got), size)))
        continue
    g2 = bytearray(got)
    w2 = bytearray(want)
    for k in range(0, size - 3, 2):
        h = got[k] | (got[k + 1] << 8)
        if (h & 0xF800) == 0xF000:
            for j in range(4):
                if k + j < size:
                    g2[k + j] = 0
                    w2[k + j] = 0
    if bytes(g2) == bytes(w2):
        ok += 1
    else:
        d = [k for k in range(size) if g2[k] != w2[k]]
        bad.append((fn, '差 %d 字节 首差 +0x%X' % (len(d), d[0])))

print('独立复核：通过 %d / %d' % (ok, ok + len(bad)))
for fn, msg in bad:
    print('  ★ 0x%08X  %s' % (fn, msg))
