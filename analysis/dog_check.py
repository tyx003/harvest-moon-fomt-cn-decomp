"""Compile analysis/tmp_mig2/dog_update.cc and diff it against func_080204CC."""
import os
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RECON = os.path.join(ROOT, 'recon', 'fomt_cn')
SRC = os.path.join(ROOT, 'analysis', 'tmp_mig2', 'dog_update.cc')
TMP = os.path.join(ROOT, 'src', '_dog_update.cc')
OC = 'C:/ARMGNU/bin/arm-none-eabi-objcopy.exe'
OBJ = os.path.join(RECON, 'build', 'src', '_dog_update.o')
REF = os.path.join(RECON, 'build', 'code_entities_cn.o')


def text(path, out):
    subprocess.run([OC, '-O', 'binary', '--only-section=.text', path, out], check=True)
    data = open(out, 'rb').read()
    os.remove(out)
    return data


def main():
    shutil.copy(SRC, TMP)
    env = dict(os.environ, PATH='C:/msys64/usr/bin;' + os.environ['PATH'])
    targets = ['build/src/_dog_update.o']
    if not os.path.exists(REF):
        targets.insert(0, 'build/code_entities_cn.o')
    r = subprocess.run(['C:/msys64/usr/bin/make.exe', '-C', RECON] + targets,
                       capture_output=True, text=True, env=env)
    if r.returncode != 0:
        print(r.stdout)
        print(r.stderr)
        return 2

    ours = text(OBJ, os.path.join(ROOT, 'analysis', 'tmp_mig2', 'a.bin'))
    ref = text(REF, os.path.join(ROOT, 'analysis', 'tmp_mig2', 'b.bin'))[0x46C:0x46C + 0xC40]
    n = min(len(ours), len(ref))
    d = next((i for i in range(n) if ours[i] != ref[i]), None)
    print('ours %d / ref %d' % (len(ours), len(ref)))
    if d is None:
        print('prefix OK')
        return 0
    lo = max(0, d - 12)
    print('first diff +0x%X' % d)
    print('  ours %s' % ours[lo:d + 20].hex(' '))
    print('  ref  %s' % ref[lo:d + 20].hex(' '))
    return 1


if __name__ == '__main__':
    sys.exit(main())
