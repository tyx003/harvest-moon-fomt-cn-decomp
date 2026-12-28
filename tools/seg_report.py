"""代码区逐段清单：用「指针密度」区分代码/数据（代码 3~5%，数据 17~22%）。"""
import re
import struct
import sys
from pathlib import Path

sys.stdout.reconfigure(encoding='utf-8')
R = Path(r'D:\Gba')
rom = (R / 'recon/fomt_cn/rom/HMCN_original.gba').read_bytes()
CODE_END = 0x080E4E80

txt = (R / 'analysis/out/sections.txt').read_text(encoding='utf-8-sig', errors='replace')
secs = []
for m in re.finditer(r'^\s*\d+\s+(\S+)\s+([0-9a-fA-F]{8})\s+([0-9a-fA-F]{8})\s+([0-9a-fA-F]{8})', txt, re.M):
    secs.append((m.group(1).lstrip('.'), int(m.group(2), 16), int(m.group(3), 16), int(m.group(4), 16)))

lds = (R / 'recon/fomt_cn/fomt_cn.lds').read_text(encoding='utf-8', errors='replace')
sec2obj = {}
for line in lds.splitlines():
    m = re.match(r'\s*\.(\S+)\s+0x([0-9a-fA-F]{8})\s*:\s*\{(.*)\}', line)
    if m:
        sec2obj[m.group(1)] = m.group(3).strip()


def src_kind(objpat, secname):
    m = re.search(r'([0-9A-Fa-f]{8})', secname)
    if m:
        addr = m.group(1).upper()
        if secname.startswith('cn_obj_34CEC'):
            cands = [R / 'src/code_entities_08034CEC' / ('f_%s.cc' % addr),
                     R / 'src/code_entities_08034CEC' / ('f_%s.s' % addr)]
        elif secname.startswith('cn_obj_ce'):
            cands = [R / 'src/code_entities' / ('ce_%s.cc' % addr),
                     R / 'src/code_entities' / ('ce_%s.s' % addr)]
        else:
            cands = []
        for p in cands:
            if p.exists():
                return ('cxx' if p.suffix == '.cc' else 'asm'), p.stem
    m = re.search(r'([\w./-]+)\.o\(', objpat)
    if not m:
        return 'unknown', ''
    name = m.group(1).split('/')[-1]
    for ext in ('cc', 's'):
        for d in ('src', 'asm'):
            if (R / d / (name + '.' + ext)).exists():
                return ('cxx' if ext == 'cc' else 'asm'), name
    sub = m.group(1).split('src/')[-1].rsplit('/', 1)[0] if 'src/' in m.group(1) else ''
    d = R / 'src' / sub
    if d.is_dir():
        ncc = len(list(d.glob('*.cc')))
        nss = len(list(d.glob('*.s')))
        if ncc or nss:
            return ('cxx' if ncc >= nss else 'asm'), name
    return 'unknown', name


def ptr_pct(lma, size):
    if size < 64:
        return 0.0
    off = lma - 0x08000000
    n = tot = 0
    for k in range(0, size - 3, 4):
        v = struct.unpack_from('<I', rom, off + k)[0]
        tot += 1
        if 0x08000000 <= v < 0x08800000:
            n += 1
    return 100.0 * n / tot if tot else 0.0


rows = []
for name, size, vma, lma in secs:
    if not (0x08000000 <= lma < CODE_END):
        continue
    if lma + size > CODE_END:
        size = CODE_END - lma
    if size <= 0:
        continue
    obj = sec2obj.get(name, '')
    if name.startswith('cn_fill'):
        kind = 'incbin'
    else:
        kind, _ = src_kind(obj, name)
    pd = ptr_pct(lma, size)
    if kind == 'incbin':
        kind = 'incbin-code' if pd < 8 else ('incbin-mixed' if pd < 15 else 'incbin-data')
    rows.append((lma, size, name, kind, pd))

rows.sort()
total = sum(r[1] for r in rows)

from collections import Counter
c = Counter()
for lma, size, name, kind, pd in rows:
    c[kind] += size

LAB = {'cxx': 'C++ 已反编译', 'asm': '汇编（源码生成）',
       'incbin-code': 'incbin · 代码', 'incbin-mixed': 'incbin · 代码/数据混合',
       'incbin-data': 'incbin · 数据', 'unknown': '未归类'}
print('代码区 0x08000000..0x%08X 共 %d 字节 / %d 段' % (CODE_END, total, len(rows)))
print()
for k in ('cxx', 'asm', 'incbin-code', 'incbin-mixed', 'incbin-data', 'unknown'):
    if c[k]:
        print('  %-24s %8d 字节  %5.1f%%' % (LAB[k], c[k], 100.0 * c[k] / total))
print()
src_sum = c['cxx'] + c['asm']
print('已由源码生成: %d 字节 (%.1f%%)' % (src_sum, 100.0 * src_sum / total))
print('仍是 incbin:  %d 字节 (%.1f%%)' % (total - src_sum - c['unknown'], 100.0 * (total - src_sum - c['unknown']) / total))
print()
print('=== 最大的 20 个 incbin 段 ===')
inc = [r for r in rows if r[3].startswith('incbin')]
for lma, size, name, kind, pd in sorted(inc, key=lambda r: -r[1])[:20]:
    print('  0x%08X..0x%08X %7d  %-16s 指针%5.1f%%  %s'
          % (lma, lma + size, size, name, pd, LAB[kind][9:]))

out = ['地址起,地址止,字节,段名,类型,指针密度%']
for lma, size, name, kind, pd in rows:
    out.append('0x%08X,0x%08X,%d,%s,%s,%.2f' % (lma, lma + size, size, name, LAB[kind], pd))
(R / 'analysis/out/code_segments.csv').write_text('\n'.join(out) + '\n', encoding='utf-8')
print()
print('已写出 analysis/out/code_segments.csv')
