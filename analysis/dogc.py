"""Compile analysis/tmp_mig2/dog_update.cc, diff vs func_080204CC, show disassembly around first diff."""
import os
import re
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RECON = os.path.join(ROOT, 'recon', 'fomt_cn')
SRC = os.path.join(ROOT, 'analysis', 'tmp_mig2', 'dog_update.cc')
TMP = os.path.join(ROOT, 'src', '_dog_update.cc')
OC = 'C:/ARMGNU/bin/arm-none-eabi-objcopy.exe'
OD = 'C:/ARMGNU/bin/arm-none-eabi-objdump.exe'
OBJ = os.path.join(RECON, 'build', 'src', '_dog_update.o')
REF = os.path.join(RECON, 'build', 'code_entities_cn.o')
TMPD = os.path.join(ROOT, 'analysis', 'tmp_mig2')


def text(path, out):
    subprocess.run([OC, '-O', 'binary', '--only-section=.text', path, out], check=True)
    data = open(out, 'rb').read()
    os.remove(out)
    return data


def disasm(binpath, lo, hi):
    r = subprocess.run([OD, '-D', '-b', 'binary', '-m', 'armv4t', '-M', 'force-thumb',
                        '--start-address=0x%x' % lo, '--stop-address=0x%x' % hi, binpath],
                       capture_output=True, text=True)
    out = []
    for line in r.stdout.splitlines():
        if not line.strip() or line.endswith(':') or line.startswith('Disassembly'):
            continue
        m = re.match(r'^\s*([0-9a-f]+):\s*((?:[0-9a-f]{2,8}\s)+)\s*(.*)$', line)
        if not m:
            continue
        out.append((int(m.group(1), 16), m.group(3).strip()))
    return out


def main():
    shutil.copy(SRC, TMP)
    env = dict(os.environ, PATH='C:/msys64/usr/bin;' + os.environ['PATH'])
    # make clean wipes build/, so rebuild the reference object if it is missing
    targets = ['build/src/_dog_update.o']
    if not os.path.exists(REF):
        targets.insert(0, 'build/code_entities_cn.o')
    r = subprocess.run(['C:/msys64/usr/bin/make.exe', '-C', RECON] + targets,
                       capture_output=True, text=True, env=env)
    if r.returncode != 0:
        print(r.stdout)
        print(r.stderr)
        return 2

    ours = text(OBJ, os.path.join(TMPD, 'a.bin'))
    ref = text(REF, os.path.join(TMPD, 'b.bin'))[0x46C:0x46C + 0xC40]
    open(os.path.join(TMPD, 'ours.bin'), 'wb').write(ours)
    open(os.path.join(TMPD, 'ref_slice.bin'), 'wb').write(ref)
    n = min(len(ours), len(ref))
    d = next((i for i in range(n) if ours[i] != ref[i]), None)
    print('ours %d / ref %d' % (len(ours), len(ref)))
    if d is None:
        print('prefix OK')
        return 0
    print('first diff +0x%X' % d)
    lo = max(0, d - 12)
    print('  ours %s' % ours[lo:d + 20].hex(' '))
    print('  ref  %s' % ref[lo:d + 20].hex(' '))

    if len(sys.argv) > 1:
        ctx = int(sys.argv[1])
        lo = max(0, d - ctx)
        hi = min(n, d + ctx)
        oa = disasm(os.path.join(TMPD, 'ours.bin'), lo, hi)
        ra = disasm(os.path.join(TMPD, 'ref_slice.bin'), lo, hi)
        print('---- ours ----')
        for a, t in oa:
            print('%04X: %s' % (a, t))
        print('---- ref ----')
        for a, t in ra:
            print('%04X: %s' % (a, t))
    return 1


if __name__ == '__main__':
    sys.exit(main())
