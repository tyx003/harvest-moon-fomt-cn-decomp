"""t.py -- one-compile harness: size + byte MATCH + seqdiff + shape diff.

usage: t.py <cand.cc> [--addr 0x0802AC38] [--list] [--shape] [--dis]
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
        return None, 'cpp failed:\n' + (r.stderr or '')[:800]
    i_.write_text(r.stdout, encoding='utf-8', errors='replace')
    r = subprocess.run([CC1PLUS, *CXXFLAGS, '-o', str(s_), str(i_)], capture_output=True,
                       text=True, errors='replace', encoding='utf-8')
    if r.returncode:
        return None, 'compile failed:\n' + (r.stderr or r.stdout)[:1500]
    bash = 'C:/msys64/usr/bin/bash.exe'
    if not Path(bash).exists():
        bash = 'bash'
    subprocess.run([bash, (ROOT / 'vendor' / 'align_sections.sh').as_posix(),
                    s_.as_posix()], capture_output=True)
    r = subprocess.run([AS, '-mcpu=arm7tdmi', '-mthumb-interwork', str(s_), '-o', str(o_)],
                       capture_output=True, text=True, errors='replace', encoding='utf-8')
    if r.returncode:
        return None, 'as failed:\n' + (r.stderr or '')[:800]
    subprocess.run([OBJCOPY, '-O', 'binary', '--only-section=.text', str(o_),
                    str(work / 'c.bin')], capture_output=True)
    blob = (work / 'c.bin').read_bytes()
    nmtxt = subprocess.run([NM, '-n', '-S', str(o_)], capture_output=True, text=True,
                           errors='replace', encoding='utf-8').stdout
    syms = []
    for line in nmtxt.splitlines():
        q = line.split()
        if len(q) == 4 and q[2] in 'Tt':
            try:
                syms.append((int(q[0], 16), int(q[1], 16), q[3]))
            except ValueError:
                pass
        elif len(q) == 3 and q[1] in 'Tt':
            try:
                syms.append((int(q[0], 16), 0, q[2]))
            except ValueError:
                pass
    syms.sort()
    return (blob, syms), None


def dis(binpath, vma):
    r = subprocess.run(['arm-none-eabi-objdump', '-D', '-b', 'binary', '-marm',
                        '-Mforce-thumb', '--adjust-vma=0x%08X' % vma, str(binpath)],
                       capture_output=True, text=True, errors='replace', encoding='utf-8')
    out = []
    for ln in r.stdout.splitlines():
        m = re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{4}\s+)+|[0-9a-f]{8}\s+)\s*(.*)$', ln)
        if not m:
            continue
        a = int(m.group(1), 16)
        raw = m.group(2).split()
        txt = re.sub(r'@.*$', '', m.group(3)).strip()
        txt = re.sub(r'\s+', ' ', txt)
        if txt:
            out.append((a, len(raw) * 2, txt))
    return out


def seqnorm(t):
    t = re.sub(r'\b(b\w*|bl)(\.n|\.w)?\s+0x[0-9a-f]+', r'\1', t)
    t = re.sub(r'\[pc, #-?\d+\]', '[pc]', t)
    return re.sub(r'\s+', ' ', t).strip()


def shnorm(t):
    t = re.sub(r'\b(r\d+|sl|fp|ip)\b', 'rX', t)
    t = re.sub(r'\b0x[0-9a-f]+', 'K', t)
    t = re.sub(r'(b\w*)(\.n|\.w)?\s+r?X?.*$', r'\1', t)
    return re.sub(r'\s+', ' ', t).strip()


def main():
    cand = Path(sys.argv[1])
    addr = 0x0802AC38
    if '--addr' in sys.argv:
        addr = int(sys.argv[sys.argv.index('--addr') + 1], 16)
    show = '--list' in sys.argv
    show_shape = '--shape' in sys.argv or show

    rom = (RECON / 'rom' / 'HMCN_original.gba').read_bytes()
    nmtxt = subprocess.run([NM, '-n', str(RECON / 'hmcn.elf')], capture_output=True,
                           text=True, errors='replace', encoding='utf-8').stdout
    syms = []
    for line in nmtxt.splitlines():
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
        print('no ROM symbol', name)
        return 2
    size = syms[k + 1][0] - addr
    want = rom[addr - BASE: addr - BASE + size]

    work = workdir.mkwork('t_')
    try:
        built, err = build(cand, work)
        if err:
            print(err)
            return 1
        blob, csyms = built
        ent = next((e for e in csyms if e[2] == name), None)
        if ent is None:
            print('candidate has no symbol', name)
            return 1
        off, fsize = ent[0], ent[1]
        if fsize and off + fsize <= len(blob):
            got = blob[off:off + fsize]
        else:
            nxt = next((a for a, s, n in csyms if a > off and s), len(blob))
            got = blob[off:nxt]
        print('SIZE  rom=%d cand=%d  delta=%+d' % (size, len(got), len(got) - size))
        if got[:size] == want and len(got) >= size:
            print('*** BYTE MATCH ***')
        else:
            n = min(len(got), len(want))
            i = 0
            while i < n and got[i] == want[i]:
                i += 1
            print('first byte diff at +0x%X (0x%08X)' % (i, addr + i))
        (work / 'got.bin').write_bytes(got)
        (work / 'want.bin').write_bytes(want)
        w = [seqnorm(t) for _, _, t in dis(work / 'want.bin', addr)]
        g = [seqnorm(t) for _, _, t in dis(work / 'got.bin', addr)]
        sm = difflib.SequenceMatcher(None, w, g, autojunk=False)
        nd = sum(max(i2 - i1, j2 - j1) for tag, i1, i2, j1, j2 in sm.get_opcodes()
                 if tag != 'equal')
        print('SEQDIFF %d  (rom %d insns, cand %d insns)' % (nd, len(w), len(g)))
        if show:
            for tag, i1, i2, j1, j2 in sm.get_opcodes():
                if tag == 'equal':
                    continue
                print('--- %s ROM[%d:%d] CAND[%d:%d]' % (tag, i1, i2, j1, j2))
                for x in range(i1, i2):
                    print('  W ' + w[x])
                for x in range(j1, j2):
                    print('  G ' + g[x])
        if show_shape:
            w2 = [shnorm(t) for _, _, t in dis(work / 'want.bin', addr)]
            g2 = [shnorm(t) for _, _, t in dis(work / 'got.bin', addr)]
            sm2 = difflib.SequenceMatcher(None, w2, g2, autojunk=False)
            nd2 = sum(max(i2 - i1, j2 - j1) for tag, i1, i2, j1, j2 in sm2.get_opcodes()
                      if tag != 'equal')
            print('SHAPE   %d' % nd2)
        if '--dis' in sys.argv:
            for a, sz, t in dis(work / 'got.bin', addr):
                print(' %08x: %s' % (a, t))
        return 0
    finally:
        shutil.rmtree(work, ignore_errors=True)


if __name__ == '__main__':
    sys.exit(main())
