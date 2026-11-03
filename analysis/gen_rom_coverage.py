import re, os, subprocess, collections

ROOT = 'D:/Gba'
LDS = ROOT + '/recon/fomt_cn/fomt_cn.lds'
ELF = ROOT + '/recon/fomt_cn/hmcn.elf'
OUT = ROOT + '/analysis/rom_coverage.md'
BT = chr(96)
NM = 'C:/ARMGNU/bin/arm-none-eabi-nm.exe'
OD = 'C:/ARMGNU/bin/arm-none-eabi-objdump.exe'

h = subprocess.run([OD, '-h', ELF], capture_output=True, text=True).stdout
sizes = {}
for l in h.splitlines():
    m = re.match(r'\s*\d+\s+(\S+)\s+([0-9a-f]{8})', l)
    if m and int(m.group(2), 16) > 0: sizes[m.group(1)] = int(m.group(2), 16)

lds = open(LDS, encoding='utf-8').read()
place = []
for m in re.finditer(r'\.(\S+)\s+0x([0-9A-Fa-f]+)\s*:\s*\{([^}]*)\}', lds):
    sec, addr, body = m.group(1), int(m.group(2), 16), m.group(3).strip()
    if 0x08000000 <= addr < 0x09000000: place.append(('.' + sec, addr, body))
place.sort(key=lambda x: x[1])

BLOBS = {'field': 0x904, 'barn': 0x154}
cache = {}
def sym_bytes(path):
    if path in cache: return cache[path]
    out = subprocess.run([NM, '-S', path], capture_output=True, text=True).stdout
    tot = 0; n = 0
    for l in out.splitlines():
        p = l.split()
        if len(p) == 4 and p[2] in 'Tt':
            tot += int(p[1], 16); n += 1
    cache[path] = (tot, n)
    return tot, n

def classify(sec, body):
    if 'cn_fill' in body: return ('ROM 原始字节资产', '-', '', '')
    if 'hw_08007130' in body: return ('ROM 原始字节资产', 'assets/hw_08007130.s', '', 'hardware 0x244 的 .incbin')
    m = re.search(r'\*/([^()]+?\.o)\(([^)]*)\)', body)
    obj = m.group(1) if m else '?'
    sub = m.group(2) if m else ''
    base = os.path.basename(obj); name = base[:-2]
    if obj.startswith('asm/'):
        return ('汇编源码', 'asm/' + name + '.s', '', '')
    cc = ROOT + '/src/' + name + '.cc'
    if os.path.exists(cc):
        kind = 'C/C++ 数据表' if sub == '.rodata' else 'C/C++ 源码'
        blob = BLOBS.get(name, 0)
        return (kind, 'src/' + name + '.cc', name, ('含 %d 字节 CN 原始字节拼接' % blob) if blob else '')
    if os.path.exists(ROOT + '/src/' + name + '.c'):
        return ('C 源码', 'src/' + name + '.c', name, '')
    if os.path.exists(ROOT + '/src/' + name + '.s'):
        return ('汇编源码', 'src/' + name + '.s', '', '')
    if os.path.exists(ROOT + '/recon/fomt_cn/cn_src/' + base.replace('.o', '.s')):
        return ('CN 反汇编源码', 'cn_src/' + base.replace('.o', '.s'), '', '')
    if os.path.exists(ROOT + '/asm/' + name + '.s'):
        return ('汇编源码', 'asm/' + name + '.s', '', '')
    return ('其它', obj, '', '')

rows = []
for sec, addr, body in place:
    sz = sizes.get(sec, 0)
    if sz == 0: continue
    kind, src, name, note = classify(sec, body)
    rows.append((addr, sz, sec, kind, src, name, note))

gaps = [(rows[i-1][0] + rows[i-1][1], rows[i][0]) for i in range(1, len(rows))
        if rows[i][0] != rows[i-1][0] + rows[i-1][1]]
cat = collections.Counter()
for r in rows: cat[r[3]] += r[1]
total = sum(r[1] for r in rows)

L = []
L.append('# ROM 覆盖清单')
L.append('')
L.append('由 ' + BT + 'analysis/gen_rom_coverage.py' + BT + ' 生成（数据源：' + BT + 'fomt_cn.lds' + BT + ' + ' + BT + 'hmcn.elf' + BT + '）。')
L.append('')
L.append('- 覆盖：' + BT + '0x%08X' % rows[0][0] + BT + ' .. ' + BT + '0x%08X' % (rows[-1][0] + rows[-1][1]) + BT + '，共 ' + BT + '0x%X' % total + BT + ' 字节 = 整个 8 MB ROM')
L.append('- 段数 **%d**，间隙 **%d**' % (len(rows), len(gaps)))
L.append('')
L.append('| 来源类型 | 字节数 | 占比 |')
L.append('|---|---:|---:|')
for k, v in cat.most_common():
    L.append('| %s | ' % k + BT + '0x%X' % v + BT + ' | %.2f%% |' % (100.0 * v / total))
L.append('')
L.append('说明：')
L.append('- **ROM 原始字节资产**：' + BT + 'assets/*.s' + BT + ' 里的 ' + BT + '.incbin "HMCN.gba", ...' + BT + '，即原 ROM 字节的拷贝；')
L.append('- **C/C++ 源码**的「冻结」列 = 对象 ' + BT + '.text' + BT + ' 中**没有符号**的部分（即 ' + BT + 'asm(...)' + BT + ' 里原样嵌入的机器码），由 ' + BT + 'nm -S' + BT + ' 符号合计与段大小之差估算；')
L.append('- 若某对象整段都是冻结块，符号合计为 0，冻结比例为 100%。')
L.append('')
L.append('## 逐段清单')
L.append('')
L.append('| # | 地址 | 大小 | 链接段 | 来源文件 | 类型 | 冻结 / 备注 |')
L.append('|---:|---|---:|---|---|---|---|')
fz_total = 0
for i, (addr, sz, sec, kind, src, name, note) in enumerate(rows, 1):
    extra = note
    if kind == 'C/C++ 源码' and name:
        obj = ROOT + '/recon/fomt_cn/build/src/%s.o' % name
        if os.path.exists(obj):
            tot, n = sym_bytes(obj)
            fz = max(0, sz - tot)
            if fz > 16:
                pct = 100.0 * fz / sz
                extra = ('冻结 ' + BT + '0x%X' % fz + BT + ' (%.0f%%)' % pct)
                if note: extra += '；' + note
                fz_total += fz
    L.append('| %d | ' % i + BT + '0x%08X' % addr + BT + ' | ' + BT + '0x%05X' % sz + BT + ' | ' + BT + sec + BT + ' | ' + BT + src + BT + ' | %s | %s |' % (kind, extra))
L.append('')
L.append('## 汇总')
L.append('')
L.append('- 已用源码对象（含冻结块）覆盖：' + BT + '0x%X' % (cat['C/C++ 源码'] + cat['C/C++ 数据表'] + cat['C 源码']) + BT + ' 字节')
L.append('- 其中仍是冻结机器码：约 ' + BT + '0x%X' % fz_total + BT + ' 字节')
L.append('- 纯汇编源码（asm/ + cn_src/）：' + BT + '0x%X' % (cat['汇编源码'] + cat['CN 反汇编源码']) + BT + ' 字节')
L.append('- 原样 ROM 资产：' + BT + '0x%X' % cat['ROM 原始字节资产'] + BT + ' 字节')
L.append('')
open(OUT, 'w', encoding='utf-8').write(chr(10).join(L))
print('rows %d gaps %d total 0x%X frozen 0x%X' % (len(rows), len(gaps), total, fz_total))
for k, v in cat.most_common(): print('  %-16s 0x%-8X %.2f%%' % (k, v, 100.0*v/total))