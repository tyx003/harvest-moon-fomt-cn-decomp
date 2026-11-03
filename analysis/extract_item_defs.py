"""Extract item .def files from the CN ROM.

String reading mirrors the engine loop at 0x0804E718:
  * read one byte at a time
  * 0x00                        -> end of string
  * 0x05 0x00                   -> end of string (control terminator)
  * 0x05 xx (xx != 0)           -> 2-byte control code, skipped
  * 0x81..0x9F / 0xE0..0xEA     -> 2-byte character
  * 0x0D / 0x0A                 -> newline, 1 byte
  * anything else               -> 1-byte character

Usage:
  python analysis/extract_item_defs.py            write analysis/out/item_defs/
  python analysis/extract_item_defs.py --check    also diff against data/item/*.def
"""
import io
import json
import os
import re
import sys

ROOT = 'D:/Gba'
ROM = ROOT + '/HMCN.gba'
OUTDIR = ROOT + '/analysis/out/item_defs'
GLYPH_TBL = 0x77B76C          # code -> font index
FONT_CSV = ROOT + '/analysis/font_final.csv'

rom = open(ROM, 'rb').read()
BASE = 0x08000000


def read_cn_string(addr, maxlen=512):
    """Return (bytes, total_len, terminator) using the engine's rules."""
    if not (BASE <= addr < BASE + len(rom)):
        return None, 0, 'badptr'
    off = addr - BASE
    out = bytearray()
    i = off
    while i - off < maxlen and i < len(rom):
        b = rom[i]
        if b == 0x00:
            return bytes(out), i - off + 1, 'nul'
        if b == 0x05:
            nxt = rom[i + 1] if i + 1 < len(rom) else 0
            if nxt == 0x00:
                return bytes(out), i - off + 2, 'ctrl0500'
            out += rom[i:i + 2]
            i += 2
            continue
        if 0x81 <= b <= 0x9F or 0xE0 <= b <= 0xEA:
            out += rom[i:i + 2]
            i += 2
            continue
        out.append(b)
        i += 1
    return bytes(out), maxlen, 'maxlen'


def u16(a):
    o = a - BASE
    return int.from_bytes(rom[o:o + 2], 'little')


def u32(a):
    o = a - BASE
    return int.from_bytes(rom[o:o + 4], 'little')


# ---- code -> font index ----
def c2i(hi, lo):
    if 0x81 <= hi <= 0x9F:
        k = (hi - 0x81) * 189 + (lo - 0x40)
    elif 0xE0 <= hi <= 0xEA:
        k = (hi - 0xC1) * 189 + (lo - 0x40)
    else:
        return None
    if not (0 <= k < 7850):
        return None
    v = u16(BASE + GLYPH_TBL + k * 2)
    return None if v == 0xFFFF else v


_font = None


def font_map():
    global _font
    if _font is None:
        _font = {}
        with io.open(FONT_CSV, encoding='utf-8-sig') as f:
            for line in f:
                p = line.rstrip('\n').split(',')
                if len(p) >= 2 and p[0].isdigit():
                    _font[int(p[0])] = p[1]
    return _font


_rodata = None


def rodata_map():
    global _rodata
    if _rodata is None:
        _rodata = {}
        path = ROOT + '/analysis/out/rodata_by_addr.txt'
        if os.path.exists(path):
            cur = None
            for line in io.open(path, encoding='utf-8', errors='replace'):
                line = line.rstrip(chr(10))
                m = re.match(r'^0x([0-9A-Fa-f]{8})\s+(.*)$', line)
                if m:
                    cur = int(m.group(1), 16)
                    _rodata[cur] = m.group(2)
                elif cur is not None and line[:1] in (' ', chr(9)):
                    _rodata[cur] += chr(10) + line.strip()
    return _rodata


def text_at(addr):
    return rodata_map().get(addr, '')


def hexstr(raw):
    return ' '.join('%02X' % b for b in raw)


# ---- tables ----
# kind: (base_addr, entry_size, count, name_sym, desc_sym, field reader)
TABLES = {
    'tool': (0x080E9EEC, 12, 83, 'sToolName%02d', 'sToolDesc%02d', 2),
    'food': (0x080ED3D8, 16, 174, 'sFoodName%03d', 'sFoodDesc%03d', 3),
    'article': (0x080EF738, 12, 97, 'sArticleName%03d', 'sArticleDesc%03d', 3),
    'product': (0x080EFBAC, 4, 103, None, None, 2),
}


def load_tags(kind):
    path = '%s/data/item/%s.def' % (ROOT, kind)
    tags = []
    if not os.path.exists(path):
        return tags
    for line in io.open(path, encoding='utf-8'):
        m = re.match(r'\s*/\*\s*[0-9A-Fa-f]+\s*\*/\s*o\(\s*(\w+)', line)
        if m:
            tags.append(m.group(1))
    return tags


def dump(kind):
    base, size, count, nfmt, dfmt, iw = TABLES[kind]
    tags = load_tags(kind)
    rows = []
    if kind == 'product':
        for i in range(count):
            a = base + i * size
            v = u32(a)
            rows.append({
                'i': i,
                'tag': tags[i] if i < len(tags) else 'PRODUCT_%02d' % i,
                'entry': '0x%08X' % a,
                'price': v & 0x7FFF,
                'kind': (v >> 15) & 1,
                'item': (v >> 16) & 0xFF,
            })
        return rows

    for i in range(count):
        a = base + i * size
        name_ptr = u32(a)
        desc_ptr = u32(a + size - 4) if size > 4 else 0
        nm, nlen, nterm = read_cn_string(name_ptr)
        if nm is None:
            break
        ds, dlen, dterm = (read_cn_string(desc_ptr) if size > 4 else (b'', 0, ''))
        row = {
            'i': i,
            'tag': tags[i] if i < len(tags) else '%s_%02d' % (kind.upper(), i),
            'entry': '0x%08X' % a,
            'name_addr': '0x%08X' % name_ptr,
            'name_len': nlen,
            'name_term': nterm,
            'desc_addr': '0x%08X' % desc_ptr if size > 4 else None,
            'desc_len': dlen,
            'desc_term': dterm if size > 4 else None,
            'name_text': text_at(name_ptr),
            'desc_text': text_at(desc_ptr) if size > 4 else '',
            'name_hex': hexstr(nm),
            'desc_hex': hexstr(ds) if ds else '',
        }
        if kind == 'tool':
            row['icon'] = u16(a + 4)
        elif kind == 'food':
            flags = u32(a + 4)
            row['drink'] = flags & 1
            row['stamina'] = int.from_bytes(rom[a - BASE + 5:a - BASE + 6], 'little', signed=True)
            row['fatigue'] = int.from_bytes(rom[a - BASE + 6:a - BASE + 7], 'little', signed=True)
            row['icon'] = u16(a + 8)
        elif kind == 'article':
            row['icon'] = u16(a + 4)
        else:
            v = u32(a)
            row['price'] = v & 0x7FFF
            row['kind'] = (v >> 15) & 1
            row['item'] = (v >> 16) & 0xFF
        rows.append(row)
    return rows


def emit_def(kind, rows):
    base, size, count, nfmt, dfmt, iw = TABLES[kind]
    lines = [
        '// generated by analysis/extract_item_defs.py from HMCN.gba',
        '// strings read with the engine rules (0x0804E718): 0x00 / 0x05 0x00 terminate,',
        '// 0x81-0x9F and 0xE0-0xEA are two-byte characters.',
        '',
    ]
    for r in rows:
        if kind == 'product':
            lines.append('/* %0*X */ o( %s, %s, %d )   // entry 0x%08X  item %d'
                         % (iw, r['i'], r['tag'], 'FOOD' if r['kind'] == 0 else 'ARTICLE',
                            r['price'], int(r['entry'], 16), r['item']))
        else:
            nsym = nfmt % r['i']
            dsym = dfmt % r['i']
            if kind == 'food':
                lines.append('/* %0*X */ o( %s, %d, %d, %d, %d, %s, %s )   // %s @%s(%d)  %s @%s(%d)'
                             % (iw, r['i'], r['tag'], r['drink'], r['stamina'], r['fatigue'],
                                r['icon'], nsym, dsym, nsym, r['name_addr'], r['name_len'],
                                dsym, r['desc_addr'], r['desc_len']))
            else:
                lines.append('/* %0*X */ o( %s, %d, %s, %s )   // %s @%s(%d)  %s @%s(%d)'
                             % (iw, r['i'], r['tag'], r['icon'], nsym, dsym, nsym,
                                r['name_addr'], r['name_len'], dsym, r['desc_addr'], r['desc_len']))
    return '\n'.join(lines) + '\n'


def emit_symbols(all_rows):
    lines = ['// symbol <addr>   generated by analysis/extract_item_defs.py']
    for kind in ('tool', 'food', 'article'):
        _base, _size, _count, nfmt, dfmt, _iw = TABLES[kind]
        for r in all_rows[kind]:
            if r.get('name_addr'):
                lines.append('%-18s %s   # %s' % (nfmt % r['i'], r['name_addr'],
                                                  r['name_text'].split('\n')[0][:16]))
                lines.append('%-18s %s   # %d bytes' % (dfmt % r['i'], r['desc_addr'],
                                                        r['desc_len']))
    return '\n'.join(lines) + '\n'


def main():
    os.makedirs(OUTDIR, exist_ok=True)
    check = '--check' in sys.argv
    all_rows = {}
    for kind in TABLES:
        rows = dump(kind)
        all_rows[kind] = rows
        path = os.path.join(OUTDIR, kind + '.def')
        io.open(path, 'w', encoding='utf-8').write(emit_def(kind, rows))
        print('%-8s %3d entries -> %s' % (kind, len(rows), path))
    io.open(os.path.join(OUTDIR, 'symbols.txt'), 'w', encoding='utf-8').write(emit_symbols(all_rows))
    io.open(os.path.join(OUTDIR, 'item_defs.json'), 'w', encoding='utf-8').write(
        json.dumps(all_rows, ensure_ascii=False, indent=1))
    print('symbols -> %s/symbols.txt' % OUTDIR)
    print('json    -> %s/item_defs.json' % OUTDIR)

    if check:
        for kind in TABLES:
            cur = '%s/data/item/%s.def' % (ROOT, kind)
            new = os.path.join(OUTDIR, kind + '.def')
            if not os.path.exists(cur):
                continue
            def payloads(path):
                out = []
                for l in io.open(path, encoding='utf-8'):
                    if not l.startswith('/*'):
                        continue
                    m = re.search(r'o\(\s*(.*?)\s*\)', l.split('//')[0])
                    if m:
                        out.append(re.sub(r'\s+', ' ', m.group(1)))
                return out
            a = payloads(cur)
            b = payloads(new)
            same = sum(1 for x, y in zip(a, b) if x == y)
            print('check %-8s current %d / extracted %d / identical-prefix %d'
                  % (kind, len(a), len(b), same))


main()
