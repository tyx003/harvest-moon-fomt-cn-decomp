"""Splice a C++ draft in place of a frozen function's asm block, build, and compare bytes.

Usage:
  python analysis/fnconv.py <name> <draft.cc> [--keep] [--sbs N]

The pristine (split) source is analysis/tmp_mig2/ce_split.cc; the result is written to
src/code_entities.cc.  The reference bytes come from recon/fomt_cn/build/code_entities_cn.o
(symbol offset/size from nm).
"""
import io
import os
import re
import subprocess
import sys

ROOT = 'D:/Gba'
CC = ROOT + '/src/code_entities.cc'
BASE = ROOT + '/analysis/tmp_mig2/ce_base.cc'
RECON = ROOT + '/recon/fomt_cn'
OC = 'C:/ARMGNU/bin/arm-none-eabi-objcopy.exe'
OD = 'C:/ARMGNU/bin/arm-none-eabi-objdump.exe'
NM = 'C:/ARMGNU/bin/arm-none-eabi-nm.exe'
TMPD = ROOT + '/analysis/tmp_mig2'
SIZES = {
    'func_080212C0': 0xE4,
    'func_08021444': 0xD8,
    'func_0802151C': 0xE0,
}


def syms(obj):
    r = subprocess.run([NM, '-S', '--defined-only', obj], capture_output=True, text=True)
    out = {}
    for line in r.stdout.splitlines():
        p = line.split()
        if len(p) == 4:
            out[p[3]] = (int(p[0], 16), int(p[1], 16))
        elif len(p) == 3:
            out[p[2]] = (int(p[0], 16), 0)
    return out


def text(obj):
    out = obj + '.fb.bin'
    subprocess.run([OC, '-O', 'binary', '--only-section=.text', obj, out], check=True)
    data = open(out, 'rb').read()
    os.remove(out)
    return data


def disasm(binpath, lo, hi):
    r = subprocess.run([OD, '-D', '-b', 'binary', '-m', 'armv4t', '-M', 'force-thumb',
                        '--start-address=0x%x' % lo, '--stop-address=0x%x' % hi, binpath],
                       capture_output=True, text=True)
    out = []
    for line in r.stdout.splitlines():
        m = re.match(r'^\s*([0-9a-f]+):\s*((?:[0-9a-f]{2,8}\s)+)\s*(.*)$', line)
        if m:
            out.append((int(m.group(1), 16), m.group(3).strip()))
    return out


def asm_stmt(src, name):
    """Return (start, end) of the asm(...) statement that defines name."""
    pat = '.globl ' + name + '\\n'
    for m in re.finditer(r'asm\("', src):
        k = m.start()
        depth = 0
        in_str = False
        j = k
        while j < len(src):
            c = src[j]
            if in_str:
                if c == '\\':
                    j += 2
                    continue
                if c == '"':
                    in_str = False
                j += 1
                continue
            if c == '"':
                in_str = True
            elif c == '(':
                depth += 1
            elif c == ')':
                depth -= 1
                if depth == 0:
                    j += 1
                    if j < len(src) and src[j] == ';':
                        j += 1
                    break
            j += 1
        if pat in src[k:j]:
            return k, j
    raise SystemExit('no asm block defines %s' % name)


def main():
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    name, draft = args[0], args[1]
    src = io.open(BASE, encoding='utf-8', newline='').read()
    body = io.open(draft, encoding='utf-8', newline='').read()
    k, j = asm_stmt(src, name)
    out = src[:k] + body.rstrip('\n') + '\n' + src[j:]
    io.open(CC, 'w', encoding='utf-8', newline='').write(out)

    env = dict(os.environ, PATH='C:/msys64/usr/bin;' + os.environ['PATH'])
    r = subprocess.run(['C:/msys64/usr/bin/make.exe', '-C', RECON, 'build/src/code_entities.o',
                        'build/code_entities_cn.o'], capture_output=True, text=True, env=env)
    if r.returncode != 0:
        print(r.stdout[-4000:])
        print(r.stderr[-4000:])
        return 2

    ours = text(RECON + '/build/src/code_entities.o')
    ref = text(RECON + '/build/code_entities_cn.o')
    off, _ = syms(RECON + '/build/code_entities_cn.o')[name]
    if '--size' in sys.argv:
        size = int(sys.argv[sys.argv.index('--size') + 1], 16)
    else:
        size = SIZES[name]
    a = ours[off:off + size]
    b = ref[off:off + size]
    nt = min(len(a), len(b))
    diffs = [i for i in range(nt) if a[i] != b[i]]
    print('%s @ +0x%X  ref %d bytes, ours @0x%X..%d' % (name, off, size, off, len(a)))
    if len(a) != size:
        print('size mismatch: ours %d' % len(a))
    if not diffs:
        print('MATCH (%d bytes) -- full-object prefix check next' % size)
        return 0
    print('%d/%d bytes differ; first +0x%X' % (len(diffs), size, diffs[0]))
    d = diffs[0]
    lo, hi = max(0, d - 8), min(size, d + 24)
    print('  ref  %s' % b[lo:hi].hex(' '))
    print('  ours %s' % a[lo:hi].hex(' '))
    if '--sbs' in sys.argv:
        open(TMPD + '/o.bin', 'wb').write(ours)
        open(TMPD + '/r.bin', 'wb').write(ref)
        oi = disasm(TMPD + '/o.bin', off, off + size)
        ri = disasm(TMPD + '/r.bin', off, off + size)
        print('--- ours ---')
        for ad, t in oi:
            print('%04X %s' % (ad - off, t))
        print('--- ref ---')
        for ad, t in ri:
            print('%04X %s' % (ad - off, t))
    return 1


sys.exit(main())
