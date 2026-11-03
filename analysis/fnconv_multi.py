"""Apply several C++ drafts at once and report per-function byte comparison.

Usage: python analysis/fnconv_multi.py manifest.txt
manifest lines: <symbol> <draft.cc>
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


def symbols(obj):
    r = subprocess.run([NM, '--defined-only', obj], capture_output=True, text=True)
    out = {}
    for line in r.stdout.splitlines():
        p = line.split()
        if len(p) == 3:
            out[p[2]] = int(p[0], 16)
    return out


def text(obj):
    q = obj + '.m.bin'
    subprocess.run([OC, '-O', 'binary', '--only-section=.text', obj, q], check=True)
    d = open(q, 'rb').read()
    os.remove(q)
    return d


def block(src, name):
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
    raise SystemExit('no block for ' + name)


def main():
    man = [l.split() for l in io.open(sys.argv[1], encoding='utf-8').read().splitlines()
           if l.strip() and not l.startswith('#')]
    src = io.open(BASE, encoding='utf-8', newline='').read()
    for name, path in man:
        k, j = block(src, name)
        body = io.open(path, encoding='utf-8', newline='').read().rstrip('\n')
        src = src[:k] + body + '\n' + src[j:]
    io.open(CC, 'w', encoding='utf-8', newline='').write(src)

    env = dict(os.environ, PATH='C:/msys64/usr/bin;' + os.environ['PATH'])
    r = subprocess.run(['C:/msys64/usr/bin/make.exe', '-C', RECON, 'build/src/code_entities.o',
                        'build/code_entities_cn.o'], capture_output=True, text=True, env=env)
    if r.returncode != 0:
        print(r.stdout[-3000:])
        print(r.stderr[-3000:])
        return 2

    ours = text(RECON + '/build/src/code_entities.o')
    ref = text(RECON + '/build/code_entities_cn.o')
    so = symbols(RECON + '/build/code_entities_cn.o')
    sn = symbols(RECON + '/build/src/code_entities.o')
    print('object: ours %d / ref %d bytes' % (len(ours), len(ref)))
    for name, path in man:
        off = so[name]
        nxt = min([v for k2, v in so.items() if v > off] or [len(ref)])
        size = nxt - off
        a = ours[off:off + size]
        b = ref[off:off + size]
        d = next((i for i in range(min(len(a), len(b))) if a[i] != b[i]), -1)
        same = sum(1 for x, y in zip(a, b) if x == y)
        status = 'MATCH' if d < 0 and len(a) == len(b) else 'diff +0x%02X' % max(d, 0)
        print('%-22s 0x%06X %4d  same %3d  %s' % (name, off, size, same, status))
    return 0


sys.exit(main())
