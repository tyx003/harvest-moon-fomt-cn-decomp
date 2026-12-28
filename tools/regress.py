"""regress.py -- 逐函数回归校验

已反编译成 C++ 的每个函数，都记录它应当在 ROM 里的字节指纹。
任何一次改动（改源码、改头文件、改合并流程）之后跑一遍，
就能知道**具体哪个函数被破坏了**，而不是只知道"make compare 挂了"。

  python regress.py --update    # 从当前源码重建清单
  python regress.py --check     # 校验已构建的 ROM
"""
import argparse
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(r'D:\Gba')
RECON = ROOT / 'recon' / 'fomt_cn'
BASE = 0x08000000
MANIFEST = Path(__file__).with_name('regression.json')

CPP_DEF = re.compile(r'^EC\s+[^;]*?\b(func_[0-9A-Fa-f]{8})\s*\(', re.M)


def symbols():
    out = subprocess.run(['arm-none-eabi-nm', '-n', str(RECON / 'hmcn.elf')],
                         capture_output=True, text=True).stdout
    ts = []
    for line in out.splitlines():
        p = line.split()
        if len(p) == 3 and p[1] in 'Tt':
            try:
                ts.append((int(p[0], 16), p[2]))
            except ValueError:
                pass
    ts.sort()
    return ts


def sizes(ts):
    d = {}
    for i, (a, n) in enumerate(ts):
        nxt = ts[i + 1][0] if i + 1 < len(ts) else a
        d[n] = max(0, nxt - a)
    return d


def cpp_funcs():
    names = set()
    for p in (ROOT / 'src').glob('*.cc'):
        t = p.read_text(encoding='utf-8', errors='replace')
        lines = t.splitlines()
        for i, l in enumerate(lines):
            if not l.startswith('EC ') or l.rstrip().endswith(';'):
                continue
            for j in range(i + 1, min(i + 4, len(lines))):
                if not lines[j].strip():
                    continue
                if lines[j].strip().startswith('{'):
                    m = re.search(r'\b(func_[0-9A-Fa-f]{8})\s*\(', l)
                    if m:
                        names.add(m.group(1))
                break
    return names


def sha(b):
    return hashlib.sha1(b).hexdigest()[:16]


def main():
    ap = argparse.ArgumentParser(description='逐函数回归校验')
    ap.add_argument('--update', action='store_true', help='从当前源码重建清单')
    ap.add_argument('--check', action='store_true', help='校验已构建的 ROM')
    args = ap.parse_args()
    if not (args.update or args.check):
        ap.print_help()
        return 2

    ts = symbols()
    size = sizes(ts)
    rom = (RECON / 'rom' / 'HMCN_original.gba').read_bytes()

    if args.update:
        names = cpp_funcs()
        entries = []
        for a, n in ts:
            if n not in names:
                continue
            s = size.get(n, 0)
            if not s:
                continue
            o = a - BASE
            entries.append({'name': n, 'addr': '0x%08X' % a, 'size': s,
                            'sha1': sha(rom[o:o + s])})
        MANIFEST.write_text(json.dumps(
            {'count': len(entries), 'entries': entries}, ensure_ascii=False, indent=1),
            encoding='utf-8')
        print('清单已更新：%d 个函数 → %s' % (len(entries), MANIFEST.name))
        return 0

    if not MANIFEST.exists():
        print('缺少清单，先跑 --update'); return 2
    doc = json.loads(MANIFEST.read_text(encoding='utf-8'))
    built = (RECON / 'hmcn.gba').read_bytes()

    bad = []
    for e in doc['entries']:
        a = int(e['addr'], 0)
        s = e['size']
        o = a - BASE
        want = sha(rom[o:o + s])
        got = sha(built[o:o + s])
        if want != got:
            bad.append((e['name'], e['addr'], s))

    print('回归集：%d 个函数' % doc['count'])
    if not bad:
        print('  全部通过 —— 每个已反编译函数在构建产物里都与原始 ROM 逐字节一致')
        return 0
    print('  %d 个函数被破坏：' % len(bad))
    for n, a, s in bad[:20]:
        print('    %-18s %s  (%d 字节)' % (n, a, s))
    if len(bad) > 20:
        print('    … 还有 %d 个' % (len(bad) - 20))
    return 1


if __name__ == '__main__':
    sys.exit(main())
