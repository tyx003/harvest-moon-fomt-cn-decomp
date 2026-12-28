"""batch harness: exact bytes + shape diff for many candidate .cc files.
usage: bt.py <addr-hex> <file.cc> [file2.cc ...]
"""
import difflib
import workdir
import re
import subprocess
import sys
import tempfile
import shutil
from pathlib import Path

ROOT = Path(r'D:\Gba')
RECON = ROOT / 'recon' / 'fomt_cn'
BASE = 0x08000000

CPP = 'cpp'
CC1PLUS = str(ROOT / 'vendor' / 'agbcc' / 'bin' / 'agbcp.exe')
AS = 'arm-none-eabi-as'
OBJCOPY = 'arm-none-eabi-objcopy'
NM = 'arm-none-eabi-nm'
OBJDUMP = 'arm-none-eabi-objdump'

INCFLAGS = ['-I', str(ROOT / 'vendor' / 'agbcc' / 'include'),
            '-I', str(ROOT / 'vendor' / 'libagbc++'),
            '-I', str(ROOT / 'vendor' / 'libsix' / 'include')]
CPPFLAGS = INCFLAGS + ['-iquote', str(ROOT), '-iquote', str(ROOT / 'include'),
                       '-Wno-trigraphs', '-fno-exceptions']
CXXFLAGS = ['-quiet', '-fno-exceptions', '-fno-rtti', '-fvtable-thunks',
            '-g', '-mthumb-interwork', '-Wimplicit', '-Wparentheses', '-Werror',
            '-O2', '-fhex-asm']


def run(cmd):
    return subprocess.run(cmd, capture_output=True, text=True, errors='replace',
                          encoding='utf-8')


def build(cand, work):
    i_, s_, o_ = work / 'c.i', work / 'c.s', work / 'c.o'
    r = run([CPP, *CPPFLAGS, str(cand)])
    if r.returncode:
        return None, 'cpp fail:\n' + (r.stderr or '')[:800]
    i_.write_text(r.stdout, encoding='utf-8', errors='replace')
    r = run([CC1PLUS, *CXXFLAGS, '-o', str(s_), str(i_)])
    if r.returncode:
        return None, 'compile fail:\n' + (r.stderr or r.stdout)[:1200]
    bash = 'C:/msys64/usr/bin/bash.exe'
    if not Path(bash).exists():
        bash = 'bash'
    run([bash, (ROOT / 'vendor' / 'align_sections.sh').as_posix(), s_.as_posix()])
    r = run([AS, '-mcpu=arm7tdmi', '-mthumb-interwork', str(s_), '-o', str(o_)])
    if r.returncode:
        return None, 'as fail:\n' + (r.stderr or '')[:800]
    run([OBJCOPY, '-O', 'binary', '--only-section=.text', str(o_), str(work / 'c.bin')])
    blob = (work / 'c.bin').read_bytes()
    nm = run([NM, '-n', str(o_)]).stdout
    syms = []
    for line in nm.splitlines():
        q = line.split()
        if len(q) == 3 and q[1] in 'Tt':
            try:
                syms.append((int(q[0], 16), q[2]))
            except ValueError:
                pass
    syms.sort()
    return (blob, syms, o_), None


def dis(binpath, vma):
    r = run([OBJDUMP, '-D', '-b', 'binary', '-marm', '-Mforce-thumb',
             '--adjust-vma=0x%08X' % vma, str(binpath)])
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
    addr = int(sys.argv[1], 16)
    files = [Path(x) for x in sys.argv[2:]]
    rom = (RECON / 'rom' / 'HMCN_original.gba').read_bytes()
    name = 'func_%08X' % addr
    nm = run([NM, '-n', str(RECON / 'hmcn.elf')]).stdout
    syms = []
    for line in nm.splitlines():
        q = line.split()
        if len(q) == 3 and q[1] in 'Tt':
            try:
                syms.append((int(q[0], 16), q[2]))
            except ValueError:
                pass
    syms.sort()
    k = next(i for i, (a, n) in enumerate(syms) if n == name)
    size = syms[k + 1][0] - addr
    want = rom[addr - BASE: addr - BASE + size]
    wl = [norm(t) for _, t in dis_rom(want, addr)]

    for f in files:
        work = workdir.mkwork('bt_')
        try:
            built, err = build(f, work)
            if err:
                print('%-22s %s' % (f.name, err.replace('\n', ' | ')[:200]))
                continue
            blob, csyms, obj = built
            off = next((a for a, n in csyms if n == name), None)
            if off is None:
                print('%-22s no symbol' % f.name)
                continue
            nxt = next((a for a, n in csyms if a > off), len(blob))
            got = blob[off:nxt]
            (work / 'got.bin').write_bytes(got)
            (work / 'want.bin').write_bytes(want)
            gl = [norm(t) for _, t in dis(work / 'got.bin', addr)]
            sm = difflib.SequenceMatcher(None, wl, gl, autojunk=False)
            nd = sum(max(i2 - i1, j2 - j1)
                     for tag, i1, i2, j1, j2 in sm.get_opcodes() if tag != 'equal')
            # exact
            fd = -1
            for i in range(min(len(want), len(got))):
                if want[i] != got[i]:
                    fd = i
                    break
            exact = (len(got) == len(want) and fd < 0)
            if fd < 0 and len(got) != len(want):
                fd = min(len(want), len(got))
            print('%-22s bytes=%-4d shape=%-4d %s' % (
                f.name, len(got), nd, 'MATCH' if exact else ('firstdiff=+0x%X' % fd)))
        finally:
            shutil.rmtree(work, ignore_errors=True)


def dis_rom(blob, addr):
    work = workdir.mkwork('rom_')
    try:
        p = work / 'w.bin'
        p.write_bytes(blob)
        return dis(p, addr)
    finally:
        shutil.rmtree(work, ignore_errors=True)


if __name__ == '__main__':
    main()
