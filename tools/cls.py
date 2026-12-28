import subprocess
import sys
from pathlib import Path

HERE = Path(r'D:\Gba\analysis\out\try\k1')
PY = sys.executable


def run(cmd):
    return subprocess.run(cmd, capture_output=True, text=True, errors='replace',
                          encoding='utf-8')


def report(path, addr='0x0802ADE8', show=0):
    r = run([PY, str(HERE / 'sbs.py'), addr, str(path)])
    if 'differing' not in r.stdout:
        print(r.stdout[-800:])
        return None
    lines = [l for l in r.stdout.splitlines() if '<<<' in l]
    pure = 0
    other = []
    for l in lines:
        left, right = l.split('|', 1)
        w = left[9:].strip()
        g = right.replace('<<<', '').strip()
        sw = w.replace('r4', 'rX').replace('r5', 'r4').replace('rX', 'r5')
        if sw == g:
            pure += 1
        else:
            other.append((l))
    print('%s: total=%d pure_r4r5=%d other=%d' % (Path(path).name, len(lines), pure, len(other)))
    for o in other[:show]:
        print('   ' + o)
    return len(lines), pure, other


if __name__ == '__main__':
    p = sys.argv[1]
    addr = sys.argv[2] if len(sys.argv) > 2 else '0x0802ADE8'
    show = int(sys.argv[3]) if len(sys.argv) > 3 else 20
    report(p, addr=addr, show=show)
