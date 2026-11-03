import struct
rom = open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TBL = 0x77B76C
mapping = {}
for line in open('D:/Gba/analysis/glyph_map_ocr.csv', encoding='utf-8-sig'):
    p = line.rstrip().split(',')
    if len(p) >= 2 and p[0].isdigit() and p[1]: mapping[int(p[0])] = p[1]
def code2glyph(k):
    o = TBL + k*2
    if o+2 > len(rom): return None
    v = struct.unpack_from('<H', rom, o)[0]
    return None if v == 0xFFFF else v
def c2i(hi, lo):
    if 0x81 <= hi <= 0x9F: k = (hi-0x81)*189 + (lo-0x40)
    elif 0xE0 <= hi <= 0xEA: k = (hi-0xC1)*189 + (lo-0x40)
    else: return None
    return code2glyph(k)
def dec(data):
    out=[]; i=0
    while i < len(data):
        b = data[i]
        if b == 0x05:
            if i+1 < len(data) and data[i+1] == 0x00: break
            i += 2; out.append(' / '); continue
        if b in (0x0D, 0x0A): i += 1; continue
        if b < 0x80: out.append(chr(b)); i += 1; continue
        if i+1 < len(data):
            g = c2i(b, data[i+1])
            out.append(mapping.get(g,'□') if g is not None else '□'); i += 2
        else: break
    return ''.join(out)
def parts(addr):
    o = addr-0x08000000
    size = u32(addr+4); p = o+12; out={}
    while p < o+size:
        tag = rom[p:p+4]; ln = u32(0x08000000+p+4)
        out[tag] = rom[p+8:p+8+ln]; p += 8+ln+(ln%2)
    return out
BASE = 0x08531BB8
s = parts(BASE)
st = s[b'STR ']
cnt = struct.unpack_from('<I', st, 0)[0]
offs = [struct.unpack_from('<I', st, 4+k*4)[0] for k in range(cnt)]
strs = [dec(st[4+cnt*4+offs[k]:(4+cnt*4+offs[k+1]) if k+1<cnt else len(st)]) for k in range(cnt)]
OUT = []
OUT.append('=== 脚本 #469  0x08531BB8  %d 条文本 ===' % cnt)
for k, t in enumerate(strs): OUT.append('[%3d] %s' % (k, t))
open('D:/Gba/analysis/s469_str.txt','w',encoding='utf-8').write(chr(10).join(OUT))
print('strings', cnt)