"""验证指定函数：掩 BL + .text 里的 ABS32（跳表），逐字节比。"""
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


def func_len(a):
    off = a - 0x08000000
    n = 0
    while n < 1200:
        sz, t = decode_thumb(sh, off + n)
        n += sz
        if t.startswith('bx '):
            break
    return n


def check(addr, src):
    size = func_len(addr)
    ss = WORK / 'v.s'
    oo = WORK / 'v.o'
    bb = WORK / 'v.bin'
    r1 = subprocess.run(['arm-none-eabi-cpp'] + INCS + [str(src)],
                        capture_output=True, text=True, errors='replace')
    if r1.returncode:
        return False, 'cpp: ' + (r1.stderr or '')[:140]
    r2 = subprocess.run([str(R / 'vendor/agbcc/bin/agbcp.exe')] + FLAGS + ['-o', str(ss)],
                        input=r1.stdout, capture_output=True, text=True, errors='replace')
    if r2.returncode:
        return False, 'agbcp: ' + (r2.stderr or '')[:140]
    ss.write_text(ss.read_text(encoding='utf-8', errors='replace') + '\n.text\n.align 2, 0\n',
                  encoding='utf-8')
    subprocess.run(['arm-none-eabi-as', '-mcpu=arm7tdmi', str(ss), '-o', str(oo)], capture_output=True)
    subprocess.run(['arm-none-eabi-objcopy', '-O', 'binary', '--only-section=.text', str(oo), str(bb)],
                   capture_output=True)
    got = bytearray(bb.read_bytes()[:size])
    want = bytearray(ROM[addr - 0x08000000: addr - 0x08000000 + size])
    if len(got) < size:
        return False, '长度 %d < %d' % (len(got), size)

    rel = subprocess.run(['arm-none-eabi-objdump', '-r', str(oo)], capture_output=True, text=True).stdout
    in_text = False
    abs32 = []
    for line in rel.splitlines():
        if 'RELOCATION RECORDS FOR' in line:
            in_text = '[.text]' in line
            continue
        if not in_text:
            continue
        m = re.match(r'\s*([0-9a-f]{8})\s+(R_ARM_ABS32)\s+(\S+)', line)
        if m:
            abs32.append(int(m.group(1), 16))

    nbl = 0
    for k in range(0, size - 3, 2):
        h = got[k] | (got[k + 1] << 8)
        if (h & 0xF800) == 0xF000:
            for j in range(4):
                got[k + j] = 0
                want[k + j] = 0
            nbl += 1
    for off in abs32:
        for j in range(4):
            if off + j < size:
                got[off + j] = 0
                want[off + j] = 0
    if bytes(got) == bytes(want):
        return True, '掩 BL %d + ABS32 %d' % (nbl, len(abs32))
    d = [k for k in range(size) if got[k] != want[k]]
    return False, '差 %d 字节 首差 +0x%X（BL %d / ABS32 %d）' % (len(d), d[0], nbl, len(abs32))


if __name__ == '__main__':
    addr = int(sys.argv[1], 16)
    src = Path(sys.argv[2])
    ok, msg = check(addr, src)
    print('%s  0x%08X  %s' % ('MATCH' if ok else 'DIFF', addr, msg))
