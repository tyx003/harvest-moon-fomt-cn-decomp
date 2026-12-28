"""shape.py -- 形状差异：把通用寄存器归一成 rX 后再比，剥离"纯轮换"

用途：判断「还差多少**结构**工作」。三档过滤的第三档（见 decSkill §3.13）：
    sbs(按地址) → seqdiff(按序列) → shape(归一化寄存器)

用法：
    python shape.py 0x0802A9C0 候选.cc
    python shape.py 0x0802A9C0 候选.cc --list     # 同时列出每处差异

注意：本工具**自己编译候选**（早先的版本读固定文件、根本不编译，
      会把上一次的产物当成本次结果，属"假匹配"类错误）。
"""
import difflib
import workdir
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(r'D:\Gba')
RECON = ROOT / 'recon' / 'fomt_cn'
BASE = 0x08000000

CPP = 'cpp'
CC1PLUS = str(ROOT / 'vendor' / 'agbcc' / 'bin' / 'agbcp.exe')
AS = 'arm-none-eabi-as'
OBJCOPY = 'arm-none-eabi-objcopy'
NM = 'arm-none-eabi-nm'
INCFLAGS = ['-I', str(ROOT / 'vendor' / 'agbcc' / 'include'),
            '-I', str(ROOT / 'vendor' / 'libagbc++'),
            '-I', str(ROOT / 'vendor' / 'libsix' / 'include')]
CPPFLAGS = INCFLAGS + ['-iquote', str(ROOT), '-iquote', str(ROOT / 'include'),
                       '-Wno-trigraphs', '-fno-exceptions']
CXXFLAGS = ['-quiet', '-fno-exceptions', '-fno-rtti', '-fvtable-thunks',
            '-g', '-mthumb-interwork', '-Wimplicit', '-Wparentheses', '-Werror',
            '-O2', '-fhex-asm']


def build(cand, work):
    i_, s_, o_ = work / 'c.i', work / 'c.s', work / 'c.o'
    r = subprocess.run([CPP, *CPPFLAGS, str(cand)], capture_output=True, text=True,
                       errors='replace', encoding='utf-8')
    if r.returncode:
        return None, 'cpp 失败:\n' + (r.stderr or '')[:600]
    i_.write_text(r.stdout, encoding='utf-8', errors='replace')
    r = subprocess.run([CC1PLUS, *CXXFLAGS, '-o', str(s_), str(i_)], capture_output=True,
                       text=True, errors='replace', encoding='utf-8')
    if r.returncode:
        return None, '编译失败:\n' + (r.stderr or r.stdout)[:800]
    bash = 'C:/msys64/usr/bin/bash.exe'
    if not Path(bash).exists():
        bash = 'bash'
    subprocess.run([bash, (ROOT / 'vendor' / 'align_sections.sh').as_posix(),
                    s_.as_posix()], capture_output=True)
    r = subprocess.run([AS, '-mcpu=arm7tdmi', '-mthumb-interwork', str(s_), '-o', str(o_)],
                       capture_output=True, text=True, errors='replace', encoding='utf-8')
    if r.returncode:
        return None, '汇编失败:\n' + (r.stderr or '')[:600]
    subprocess.run([OBJCOPY, '-O', 'binary', '--only-section=.text', str(o_),
                    str(work / 'c.bin')], capture_output=True)
    blob = (work / 'c.bin').read_bytes()
    nm = subprocess.run([NM, '-n', str(o_)], capture_output=True, text=True,
                        errors='replace', encoding='utf-8').stdout
    syms = []
    for line in nm.splitlines():
        q = line.split()
        if len(q) == 3 and q[1] in 'Tt':
            try:
                syms.append((int(q[0], 16), q[2]))
            except ValueError:
                pass
    syms.sort()
    return (blob, syms), None


def dis(binpath, addr, vma):
    r = subprocess.run(['arm-none-eabi-objdump', '-D', '-b', 'binary', '-marm',
                        '-Mforce-thumb', '--adjust-vma=0x%08X' % vma, str(binpath)],
                       capture_output=True, text=True, errors='replace', encoding='utf-8')
    out = []
    for ln in r.stdout.splitlines():
        m = re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{4}\s+)+|[0-9a-f]{8}\s+)\s*(.*)$', ln)
        if not m:
            continue
        a = int(m.group(1), 16)
        txt = re.sub(r'@.*$', '', m.group(3)).strip()
        txt = re.sub(r'\s+', ' ', txt)
        if txt:
            out.append((a, txt))
    return out


def norm(t):
    t = re.sub(r'\b(r\d+|sl|fp|ip)\b', 'rX', t)
    t = re.sub(r'\b0x[0-9a-f]+', 'K', t)
    t = re.sub(r'(b\w*)(\.n|\.w)?\s+r?X?.*$', r'\1', t)
    return re.sub(r'\s+', ' ', t).strip()


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        return 2
    addr = int(sys.argv[1], 16)
    cand = Path(sys.argv[2])
    show = '--list' in sys.argv

    rom = (RECON / 'rom' / 'HMCN_original.gba').read_bytes()
    nm = subprocess.run([NM, '-n', str(RECON / 'hmcn.elf')], capture_output=True,
                        text=True, errors='replace', encoding='utf-8').stdout
    syms = []
    for line in nm.splitlines():
        q = line.split()
        if len(q) == 3 and q[1] in 'Tt':
            try:
                syms.append((int(q[0], 16), q[2]))
            except ValueError:
                pass
    syms.sort()
    name = 'func_%08X' % addr
    k = next((i for i, (a, n) in enumerate(syms) if n == name), None)
    if k is None:
        print('ROM 符号表里没有', name)
        return 2
    size = syms[k + 1][0] - addr if k + 1 < len(syms) else 0x400

    work = workdir.mkwork('shape_')
    try:
        built, err = build(cand, work)
        if err:
            print(err)            # 编译失败就明确报错，绝不读旧产物
            return 1
        blob, csyms = built
        off = next((a for a, n in csyms if n == name), None)
        if off is None:
            print('候选里没有符号', name)
            return 1
        nxt = next((a for a, n in csyms if a > off), len(blob))
        (work / 'got.bin').write_bytes(blob[off:nxt])
        (work / 'want.bin').write_bytes(rom[addr - BASE: addr - BASE + size])

        w = [norm(t) for _, t in dis(work / 'want.bin', addr, addr)]
        g = [norm(t) for _, t in dis(work / 'got.bin', addr, addr)]
        print('ROM %d 条  CAND %d 条' % (len(w), len(g)))
        sm = difflib.SequenceMatcher(None, w, g, autojunk=False)
        nd = 0
        for tag, i1, i2, j1, j2 in sm.get_opcodes():
            if tag == 'equal':
                continue
            nd += max(i2 - i1, j2 - j1)
            if show:
                print('--- %s ROM[%d:%d] CAND[%d:%d]' % (tag, i1, i2, j1, j2))
                for x in range(i1, i2):
                    print('  W ' + w[x])
                for x in range(j1, j2):
                    print('  G ' + g[x])
        print('SHAPE diff = %d / %d  (ratio %.3f)'
              % (nd, max(len(w), len(g)), sm.ratio()))
        return 0
    finally:
        shutil.rmtree(work, ignore_errors=True)


if __name__ == '__main__':
    sys.exit(main())
