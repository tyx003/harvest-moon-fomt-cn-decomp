"""批量验证 c34 各批次的候选：对每个切片整段逐字节比对（掩 BL + ABS32），
挑出唯一通过的版本。"""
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
SRC = R / 'src/code_entities_08034CEC'
HI = 0x0803A638

INCS = ['-I', str(R / 'vendor/agbcc/include'), '-I', str(R / 'vendor/libagbc++'),
        '-I', str(R / 'vendor/libsix/include'), '-iquote', str(R),
        '-iquote', str(R / 'include'), '-Wno-trigraphs', '-fno-exceptions']
FLAGS = ['-quiet', '-fno-exceptions', '-fno-rtti', '-fvtable-thunks', '-g',
         '-mthumb-interwork', '-Wimplicit', '-Wparentheses', '-O2', '-fhex-asm']

allf = sorted(set([int(p.stem[2:], 16) for p in SRC.glob('f_*.s')] +
                  [int(p.stem[2:], 16) for p in SRC.glob('f_*.cc')]))


def slice_size(a):
    i = allf.index(a)
    return (allf[i + 1] if i + 1 < len(allf) else HI) - a


def compile_one(src):
    ss = WORK / 'b.s'
    oo = WORK / 'b.o'
    bb = WORK / 'b.bin'
    r1 = subprocess.run(['arm-none-eabi-cpp'] + INCS + [str(src)],
                        capture_output=True, text=True, errors='replace')
    if r1.returncode:
        return None, 'cpp'
    r2 = subprocess.run([str(R / 'vendor/agbcc/bin/agbcp.exe')] + FLAGS + ['-o', str(ss)],
                        input=r1.stdout, capture_output=True, text=True, errors='replace')
    if r2.returncode:
        return None, 'agbcp'
    # 复刻 align_sections.sh
    txt = ss.read_text(encoding='utf-8', errors='replace')
    for sec in re.findall(r'^\t\.section ([A-Za-z0-9_.]+),"ax",%progbits$', txt, re.M):
        txt += '\n\t.section "%s"\n\t.align 2, 0\n' % sec
    txt += '\n\t.text\n\t.align 2, 0\n'
    ss.write_text(txt, encoding='utf-8')
    if subprocess.run(['arm-none-eabi-as', '-mcpu=arm7tdmi', str(ss), '-o', str(oo)],
                      capture_output=True).returncode:
        return None, 'as'
    hdr = subprocess.run(['arm-none-eabi-objdump', '-h', str(oo)], capture_output=True, text=True).stdout
    code_sec = '.text'
    for line in hdr.splitlines():
        m2 = re.match(r'\s*\d+\s+(\.ce34_[0-9A-Fa-f]+)\s+([0-9a-f]{8})', line)
        if m2 and int(m2.group(2), 16) > 0:
            code_sec = m2.group(1)
            break
    subprocess.run(['arm-none-eabi-objcopy', '-O', 'binary', '--only-section=' + code_sec, str(oo), str(bb)],
                   capture_output=True)
    return (bb.read_bytes(), oo), ''


def check(addr, src):
    size = slice_size(addr)
    res, err = compile_one(src)
    if res is None:
        return False, err
    got_raw, oo = res
    if len(got_raw) < size:
        got_raw = got_raw + bytes(size - len(got_raw))
    got = bytearray(got_raw[:size])
    want = bytearray(ROM[addr - 0x08000000: addr - 0x08000000 + size])
    rel = subprocess.run(['arm-none-eabi-objdump', '-r', str(oo)], capture_output=True, text=True).stdout
    in_text = False
    abs32 = []
    for line in rel.splitlines():
        if 'RELOCATION RECORDS FOR' in line:
            in_text = '[.text]' in line
            continue
        if in_text:
            m = re.match(r'\s*([0-9a-f]{8})\s+R_ARM_ABS32\s+', line)
            if m:
                abs32.append(int(m.group(1), 16))
    for k in range(0, size - 3, 2):
        h = got[k] | (got[k + 1] << 8)
        if (h & 0xF800) == 0xF000:
            for j in range(4):
                got[k + j] = 0
                want[k + j] = 0
    for off in abs32:
        for j in range(4):
            if off + j < size:
                got[off + j] = 0
                want[off + j] = 0
    if bytes(got) == bytes(want):
        return True, ''
    d = [k for k in range(size) if got[k] != want[k]]
    return False, 'diff %d @+0x%X' % (len(d), d[0])


cands = {}
_pat = ['c34?/**/f_*.cc', 's16/**/f_*.cc', 's17/**/f_*.cc']
_all = []
for _p in _pat:
    _all += sorted((R / 'analysis/out/try').glob(_p))
for p in _all:
    m = re.match(r'f_([0-9A-F]{8})', p.stem)
    if m:
        cands.setdefault(int(m.group(1), 16), []).append(p)

print('候选地址 %d 个' % len(cands))
winners = {}
for a in sorted(cands):
    for p in cands[a]:
        ok, msg = check(a, p)
        if ok:
            winners[a] = p
            print('  ✓ 0x%08X  %s' % (a, p.relative_to(R / 'analysis/out/try')))
            break
    else:
        print('  ✗ 0x%08X  %d 个候选全不过（最后: %s）' % (a, len(cands[a]), msg))

print()
print('通过 %d 个' % len(winners))
import json
json.dump({('%08X' % a): str(p) for a, p in winners.items()},
          open(R / 'analysis/out/c34_winners.json', 'w'), indent=1)
print('已写出 analysis/out/c34_winners.json')
