"""从 OCR 结果构建 index->汉字 映射（含清洗与人工修正）。"""
import glob
import os
import re

D = r'D:\Gba\analysis\glyphs'
ROM = r'D:\Gba\archive\HMCN.gba'
BASE, PITCH, NG = 0x752E7C, 24, 6923
TBL = 0x77B76C
rom = open(ROM, 'rb').read()

ORDER = [
    ('标点、数学符号、英文字母.txt', 0),
    ('希腊、俄文、日文假名.txt', 1),
    ('特殊符号、俄文补充、片假名补充、罗马数字、单位.txt', 2),
    ('第4张图及后续.txt', 3),
]

# 人工修正：前两行（标点），依据渲染图逐格核对
FIX = {
    0: '', 1: '，', 2: '、', 3: '。', 4: '．', 5: '・', 6: '…', 7: '：',
    8: '？', 9: '！',
    578: '不', 586: '东', 709: '你', 1300: '子', 1072: '哦',
}
BLACK = set('㏄□?�')

CJK = re.compile(r'[\u4e00-\u9fff\u3000-\u303f\uff00-\uffef\u3040-\u30ff]')


def clean(tok):
    tok = tok.strip().replace('\ufeff', '')
    if not tok:
        return None
    if CJK.match(tok[0]):
        return tok[0]
    return tok


def sheet_rows(fn):
    rows = []
    for line in open(os.path.join(D, fn), encoding='utf-8', errors='replace'):
        line = line.rstrip('\n')
        if not line.strip():
            continue
        rows.append(line.split(','))
    return rows


mapping = {}
for fn, s0 in ORDER:
    rows = sheet_rows(fn)
    for ri, cells in enumerate(rows):
        idx0 = (s0 * 20 + ri) * 10
        # 去掉行首空字段（第 0 行首格是空字模）
        if cells and cells[0].strip() == '':
            cells = cells[1:]
        for ci, raw in enumerate(cells):
            if ci >= 10:
                break
            idx = idx0 + ci
            if idx >= NG:
                break
            ch = clean(raw)
            if ch and ch not in BLACK:
                mapping[idx] = ch

for k, v in FIX.items():
    if v:
        mapping[k] = v

print('映射条目 %d / %d' % (len(mapping), NG))

def u16(o):
    return int.from_bytes(rom[o:o + 2], 'little')


def c2i(hi, lo):
    k = (hi - 0x81) * 189 + (lo - 0x40) if 0x81 <= hi <= 0x9F else (hi - 0xC1) * 189 + (lo - 0x40)
    return u16(TBL + k * 2)


anchors = [(0x89, 0x6E, '你'), (0x8F, 0x86, '是'), (0x88, 0xA7, '不'), (0x8D, 0xBB, '怎'),
           (0x92, 0x49, '的'), (0x8C, 0x8A, '子'), (0x89, 0x9D, '偷'), (0x8B, 0x76, '啊'),
           (0x95, 0x89, '谁'), (0x8B, 0x61, '哦'), (0x81, 0x48, '？'), (0x81, 0x49, '！')]
hit = 0
report = []
for hi, lo, want in anchors:
    idx = c2i(hi, lo)
    got = mapping.get(idx, '?')
    ok = got == want
    hit += ok
    report.append('%02X%02X want=%-2s idx=%-5d got=%-2s %s' % (hi, lo, want, idx, got, 'OK' if ok else 'X'))
report.append('anchor %d/%d' % (hit, len(anchors)))

# 解码罗塞塔
i = 0x5B0D3C
out = []
while i < 0x5B0D3C + 0x60:
    b = rom[i]
    if b == 0x0D:
        i += 1
        continue
    if b == 0x0A:
        out.append('\n')
        i += 1
        continue
    if b == 0x05:
        i += 2
        continue
    if 0x81 <= b <= 0x9F or 0xE0 <= b <= 0xEA:
        out.append(mapping.get(c2i(b, rom[i + 1]), '□'))
        i += 2
    else:
        out.append(chr(b) if 32 <= b < 127 else '.')
        i += 1

open(r'D:\Gba\analysis\tmp_mig2\decode_test.txt', 'w', encoding='utf-8').write('\n'.join(report) + '\n\n' + ''.join(out))

# 保存映射
with open(r'D:\Gba\analysis\glyph_map_ocr.csv', 'w', encoding='utf-8-sig', newline='') as f:
    f.write('index,char\n')
    for k in sorted(mapping):
        f.write('%d,%s\n' % (k, mapping[k]))
print('写出 glyph_map_ocr.csv')
