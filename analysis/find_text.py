
import struct
rom = open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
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

# 建 glyph -> k
glyph2k = {}
for k in range(8000):
    g = code2glyph(k)
    if g is not None and g not in glyph2k:
        glyph2k[g] = k
# 建 char -> k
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

target = '看漫画吗'
out = b''
ok = True
for ch in target:
    k = char2k.get(ch)
    if k is None:
        print('字符「%s」不在映射里' % ch); ok = False; break
    out += k2bytes(k)
print('「%s」-> %s   (每个字 k: %s)' % (target, out.hex(' '), [char2k.get(c) for c in target]))

def parts(addr):
    o = addr-0x08000000
    if rom[o:o+4] != b'SCR ': return None
    size = u32(addr+4); p = o+8
    out = {}
    p += 4
    while p < o+8+size:
        tag = rom[p:p+4]; ln = u32(0x08000000+p+4)
        out[tag] = rom[p+8:p+8+ln]
        p += 8+ln+(ln%2)
    return out

hits = []
if ok:
    for idx in range(1, 1329):
        s = parts(u32(0x080F8230 + idx*4))
        if not s or b'STR ' not in s: continue
        st = s[b'STR ']
        i = 0
        while True:
            i = st.find(out, i)
            if i < 0: break
            hits.append((idx, i)); i += 1
print('找到 %d 处' % len(hits))
for idx, off in hits:
    print('  脚本 #%d  STR 偏移 %d' % (idx, off))
