
import struct
rom = open('D:/Gba/HMCN.gba','rb').read()
TBL = 0x77B76C
mapping = {}
for line in open('D:/Gba/analysis/glyph_map_ocr.csv', encoding='utf-8-sig'):
    p = line.rstrip().split(',')
    if len(p) >= 2 and p[0].isdigit() and p[1]:
        mapping[int(p[0])] = p[1]
def code2glyph(k):
    o = TBL + k*2
    if o+2 > len(rom): return None
    v = struct.unpack_from('<H', rom, o)[0]
    return None if v == 0xFFFF else v
glyph2k = {}
for k in range(8000):
    g = code2glyph(k)
    if g is not None and g not in glyph2k:
        glyph2k[g] = k
char2k = {}
for g, ch in mapping.items():
    if g in glyph2k and ch not in char2k:
        char2k[ch] = glyph2k[g]
def k2bytes(k):
    if k < 0x1F*189:
        hi = 0x81 + k//189; lo = 0x40 + k%189
    else:
        kk = k - 0x1F*189
        hi = 0xC1 + kk//189; lo = 0x40 + kk%189
    return bytes([hi, lo])
for w in ['好像','怀孕','看漫画','漫画','看']:
    out = b''
    miss = []
    for ch in w:
        k = char2k.get(ch)
        if k is None: miss.append(ch); continue
        out += k2bytes(k)
    print('%s -> %s  缺失:%s' % (w, out.hex(' '), ','.join(miss) or '无'))
