"""从 CN ROM 的 item 表里导出名字/描述字符串，生成对应 .def 的替换内容。

表结构（与 src/item.cc 一致）：
    ToolInfo    { char const * name; u16 icon; char const * desc; }   12 字节
    FoodInfo    { name; flags(4); u16 icon; pad; desc }               16 字节
    ArticleInfo { name; u16 icon; char const * desc; }                12 字节
    ProductInfo { u32 price:15; u32 kind:1; u32 item:8 }               4 字节
"""
import json

ROM = r'D:\Gba\HMCN.gba'
c = open(ROM, 'rb').read()

SYMS = {
    'tool': 0x080E9EEC,
    'food': 0x080ED3D8,
    'article': 0x080EF738,
    'product': 0x080EFBAC,
}


def u16(a):
    o = a - 0x08000000
    return int.from_bytes(c[o:o + 2], 'little')


def u32(a):
    o = a - 0x08000000
    return int.from_bytes(c[o:o + 4], 'little')


def cstr(a, maxlen=256):
    o = a - 0x08000000
    if o < 0 or o >= len(c):
        return None
    e = o
    while e < len(c) and e - o < maxlen and c[e] != 0:
        e += 1
    return c[o:e]


def esc(b):
    out = []
    for v in b:
        if v == 0x0D:
            out.append('\\r')
        elif v == 0x0A:
            out.append('\\n')
        elif v == 0x22:
            out.append('\\"')
        elif v == 0x5C:
            out.append('\\\\')
        elif 32 <= v < 127:
            out.append(chr(v))
        else:
            out.append('\%03o' % v)
    return '"' + ''.join(out) + '"'


def dump(kind, base, size, n):
    rows = []
    for i in range(n):
        a = base + i * size
        name = cstr(u32(a))
        desc = cstr(u32(a + size - 4))
        if name is None:
            break
        row = {'i': i, 'addr': '0x%08X' % a, 'name': esc(name) if name else '""',
               'desc': esc(desc) if desc else 'nullptr'}
        if kind == 'tool':
            row['icon'] = u16(a + 4)
        elif kind == 'food':
            flags = u32(a + 4)
            row['drink'] = flags & 1
            row['stamina'] = int.from_bytes(c[a - 0x08000000 + 5:a - 0x08000000 + 6], 'little', signed=True)
            row['fatigue'] = int.from_bytes(c[a - 0x08000000 + 6:a - 0x08000000 + 7], 'little', signed=True)
            row['icon'] = u16(a + 8)
        elif kind == 'article':
            row['icon'] = u16(a + 4)
        else:
            v = u32(a)
            row['price'] = v & 0x7FFF
            row['iskind'] = (v >> 15) & 1
            row['item'] = (v >> 16) & 0xFF
        rows.append(row)
    return rows


out = {}
out['tool'] = dump('tool', SYMS['tool'], 12, 83)
out['food'] = dump('food', SYMS['food'], 16, 174)
out['article'] = dump('article', SYMS['article'], 12, 97)
out['product'] = dump('product', SYMS['product'], 4, 105)

for k, v in out.items():
    print('%s: %d 条' % (k, len(v)))
    for r in v[:3]:
        print('   ', r)
json.dump(out, open(r'D:\Gba\analysis\tmp_mig2\item_tables.json', 'w', encoding='utf-8'),
          ensure_ascii=False, indent=1)
