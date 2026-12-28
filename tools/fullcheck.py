"""Splice candidate .cc files into a copy of src/code_entities.cc, compile the whole
TU, relink the whole ROM (linkcheck.py) and byte-compare with the original ROM.

This is the ground-truth check: unlike `integ.py --verify` it does not mask bl
targets, does not shrink the compared range, and sees layout shifts caused by
deleted frozen bytes anywhere in the replaced asm block.

usage: fullcheck.py <dir-with-f_XXXXXXXX.cc> [workdir]
"""
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(r'D:\Gba')
SRC = ROOT / 'src' / 'code_entities.cc'
RECON = ROOT / 'recon' / 'fomt_cn'
WORK = ROOT / 'analysis' / 'out' / 'try' / 'j1' / 'work'

CPP = 'cpp'
CC1PLUS = str(ROOT / 'vendor' / 'agbcc' / 'bin' / 'agbcp.exe')
AS = 'arm-none-eabi-as'

INCFLAGS = ['-I', str(ROOT / 'vendor' / 'agbcc' / 'include'),
            '-I', str(ROOT / 'vendor' / 'libagbc++'),
            '-I', str(ROOT / 'vendor' / 'libsix' / 'include')]
CPPFLAGS = INCFLAGS + ['-iquote', str(ROOT), '-iquote', str(ROOT / 'include'),
                       '-Wno-trigraphs', '-fno-exceptions']
CXXFLAGS = ['-quiet', '-fno-exceptions', '-fno-rtti', '-fvtable-thunks',
            '-g', '-mthumb-interwork', '-Wimplicit', '-Wparentheses', '-Werror',
            '-O2', '-fhex-asm']

FUNC_RE = re.compile(r'^EC\s+[^;{]*?\b(func_[0-9A-Fa-f]{8})\s*\(', re.M)


def strip_includes(text):
    out = [l for l in text.splitlines() if not re.match(r'^\s*#include\b', l)]
    while out and not out[0].strip():
        out.pop(0)
    return '\n'.join(out).rstrip() + '\n'


def splice(lines, name, body):
    idx = None
    for i, l in enumerate(lines):
        if re.search(r'\.globl\s+%s\b' % re.escape(name), l):
            idx = i
            break
    if idx is None:
        return lines, 'no asm block for %s' % name
    start = None
    for i in range(idx, -1, -1):
        if re.match(r'^\s*asm\(', lines[i]):
            start = i
            break
    end = None
    for i in range(start, len(lines)):
        if re.search(r'\);\s*$', lines[i]):
            end = i
            break
    block = ''.join(lines[start:end + 1])
    globls = re.findall(r'\.globl\s+(\w+)', block)
    if globls != [name]:
        return lines, 'block defines %s' % globls
    return lines[:start] + [body if body.endswith('\n') else body + '\n'] + lines[end + 1:], None


def run(cmd, cwd=None):
    return subprocess.run(cmd, capture_output=True, text=True, errors='replace',
                          encoding='utf-8', cwd=cwd)


def build(lines, outdir):
    out = Path(outdir)
    out.mkdir(parents=True, exist_ok=True)
    merged = out / 'merged.cc'
    merged.write_text(''.join(lines), encoding='utf-8')
    s1, s2 = out / 'm.i', out / 'm.s'
    s3 = out / 'src' / 'code_entities.o'   # must match lds '*/src/code_entities.o(.text)'
    s3.parent.mkdir(parents=True, exist_ok=True)
    r = run([CPP, *CPPFLAGS, str(merged)])
    if r.returncode:
        print('cpp failed:\n' + r.stderr[:3000]); return None
    s1.write_text(r.stdout, encoding='utf-8', errors='replace')
    r = run([CC1PLUS, *CXXFLAGS, '-o', str(s2), str(s1)])
    if r.returncode:
        print('agbcp failed:\n' + (r.stderr or r.stdout)[:4000]); return None
    bash = 'C:/msys64/usr/bin/bash.exe'
    r = run([bash, (ROOT / 'vendor' / 'align_sections.sh').as_posix(), s2.as_posix()])
    if r.returncode:
        print('align failed:\n' + (r.stderr or '')[:1500]); return None
    r = run([AS, '-mcpu=arm7tdmi', '-mthumb-interwork', str(s2), '-o', str(s3)])
    if r.returncode:
        print('as failed:\n' + (r.stderr or '')[:3000]); return None
    return s3


def main(cand_dir, workdir):
    cands = []
    for f in sorted(Path(cand_dir).glob('*.cc')):
        raw = f.read_text(encoding='utf-8', errors='replace')
        m = FUNC_RE.search(raw)
        stem = re.match(r'^f_([0-9A-Fa-f]{8})$', f.stem)
        name = ('func_' + stem.group(1).upper().rjust(8, '0')) if stem else (m.group(1) if m else None)
        if not name:
            print('skip', f.name); continue
        cands.append((name, strip_includes(raw)))
    if not cands:
        print('no candidates'); return 2
    lines = SRC.read_text(encoding='utf-8').splitlines(keepends=True)
    for name, body in cands:
        lines, err = splice(lines, name, body)
        print(('spliced %s' % name) if not err else ('FAIL %s: %s' % (name, err)))
        if err:
            return 2
    obj = build(lines, workdir)
    if obj is None:
        return 1
    print('--- whole-ROM relink check ---')
    r = run([sys.executable, str(WORK / 'linkcheck.py'), str(obj), str(Path(workdir) / 'link')])
    print(r.stdout.rstrip())
    if r.stderr.strip():
        print(r.stderr[:2000])
    return r.returncode


if __name__ == '__main__':
    md = sys.argv[2] if len(sys.argv) > 2 else 'D:/Gba/analysis/out/try/j1/work/fc'
    sys.exit(main(sys.argv[1], md))
