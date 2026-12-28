import re, subprocess, sys, pathlib
ROOT = pathlib.Path(r'D:\Gba')
P3 = ROOT / 'analysis' / 'out' / 'try' / 'p3'
py = sys.executable


def run(cand, addr='0x0802A9C0', ln='0x154'):
    r = subprocess.run([py, str(P3/'seqdiff.py'), addr, str(cand), ln],
                       capture_output=True, text=True, errors='replace', encoding='utf-8')
    out = r.stdout + r.stderr
    m = re.search(r'ROM (\d+) instructions, CAND (\d+) instructions', out)
    tot = re.search(r'total (\d+) differing instructions', out)
    nm = pathlib.Path(cand).name
    if not m or not tot:
        print('%-22s FAILED' % nm)
        print(out[:1200])
        return None
    print('%-22s ROM %s / CAND %s  diff %s' % (nm, m.group(1), m.group(2), tot.group(1)))
    return int(tot.group(1))


if __name__ == '__main__':
    addr = sys.argv[1]
    ln = sys.argv[2]
    for f in sys.argv[3:]:
        run(f, addr, ln)
