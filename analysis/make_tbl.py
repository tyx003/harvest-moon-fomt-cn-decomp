"""由「SJIS 码 -> 字模索引」表（0x77B76C 起）+ 字模索引->汉字 表，生成 cn.tbl。

用法：
  python make_tbl.py            # 生成 output/cn.tbl
"""
import struct, csv, os

ROM = r'D:\Gba\HMCN.gba'
OUTDIR = r'D:\Gba\analysis\font_glyphs\output'
MAPCSV = os.path.join(OUTDIR, 'mapping.csv')
TBL_ADDR = 0x77B76C          # code table: idx = u16[TBL + (code-0x8140)*2]
CODE_BASE = 0x8140
MAX_GLYPH = 6920

d = open(ROM, 'rb').read()

# 字模索引 -> 字符
g2c = {}
for r in csv.DictReader(open(MAPCSV, encoding='utf-8-sig')):
    g2c[int(r['index'])] = r['char']

# code table
rows = []
k = 0
while TBL_ADDR + k * 2 + 2 <= len(d):
    v = struct.unpack_from('<H', d, TBL_ADDR + k * 2)[0]
    if v != 0xFFFF and v > MAX_GLYPH:
        break
    code = CODE_BASE + k
    if v != 0xFFFF and v <= MAX_GLYPH:
        ch = g2c.get(v)
        if ch and ch not in ('?', 'EMPTY', ''):
            rows.append((code, ch))
    k += 1

with open(os.path.join(OUTDIR, 'cn.tbl'), 'w', encoding='utf-8', newline='\n') as fp:
    for code, ch in rows:
        fp.write('%04X=%s\n' % (code, ch))

print('codes scanned :', k)
print('tbl entries   :', len(rows))
print('code range    : %04X - %04X' % (rows[0][0], rows[-1][0]))
print('written       :', os.path.join(OUTDIR, 'cn.tbl'))
