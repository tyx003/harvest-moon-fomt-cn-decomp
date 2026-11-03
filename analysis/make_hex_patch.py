"""Write extracted item strings back: editable .hex list -> IPS patch / patched ROM.

Reads analysis/out/item_defs/item_defs.json (made by extract_item_defs.py),
writes:

  analysis/out/item_defs/strings.hex    editable:  <addr> <len> <hex bytes...>  # tag/kind
  analysis/out/item_defs/items.ips      IPS patch (offset = addr - 0x08000000)
  analysis/out/item_defs/items_patched.gba  (only with --apply)

The .hex file is the source of truth for the write-back: edit the bytes there,
re-run with --apply / --ips, and the patch follows.

Usage:
  python analysis/make_hex_patch.py                 # regenerate strings.hex + items.ips
  python analysis/make_hex_patch.py --write         # push strings.hex bytes into the ROM copy
  python analysis/make_hex_patch.py --check         # verify the ROM still matches strings.hex
"""
import io
import json
import os
import struct
import sys

ROOT = 'D:/Gba'
ROM = ROOT + '/HMCN.gba'
OUT = ROOT + '/analysis/out/item_defs'
JSON = OUT + '/item_defs.json'
HEX = OUT + '/strings.hex'
IPS = OUT + '/items.ips'
PATCHED = OUT + '/items_patched.gba'
BASE = 0x08000000

rom = open(ROM, 'rb').read()


def load_rows():
    d = json.load(io.open(JSON, encoding='utf-8'))
    rows = []
    for kind in ('tool', 'food', 'article'):
        for r in d[kind]:
            rows.append((int(r['name_addr'], 16), r['name_len'], r['tag'], kind + '.name'))
            rows.append((int(r['desc_addr'], 16), r['desc_len'], r['tag'], kind + '.desc'))
    rows.sort()
    return rows


def emit_hex(rows):
    lines = ['// addr        len  bytes...                                              # owner',
             '// edit only the hex bytes; len is the slot size (includes terminator)']
    for addr, ln, tag, what in rows:
        raw = rom[addr - BASE:addr - BASE + ln]
        if len(raw) != ln:
            continue
        hexs = ' '.join('%02X' % b for b in raw)
        lines.append('0x%08X  %3d  %-48s # %s %s' % (addr, ln, hexs, tag, what))
    return '\n'.join(lines) + '\n'


def parse_hex():
    rows = []
    for line in io.open(HEX, encoding='utf-8'):
        line = line.split('#')[0].strip()
        if not line or not line.startswith('0x'):
            continue
        parts = line.split()
        addr = int(parts[0], 16)
        ln = int(parts[1])
        data = bytes(int(x, 16) for x in parts[2:])
        if len(data) != ln:
            raise SystemExit('bad length at 0x%08X: %d vs %d' % (addr, len(data), ln))
        rows.append((addr, data))
    return rows


def write_ips(rows, path):
    out = bytearray(b'PATCH')
    for addr, data in sorted(rows):
        off = addr - BASE
        if off > 0xFFFFFF:
            raise SystemExit('offset too big for IPS: 0x%X' % off)
        i = 0
        while i < len(data):
            chunk = data[i:i + 0xFFFF]
            out += off.to_bytes(3, 'big') + len(chunk).to_bytes(2, 'big') + chunk
            off += len(chunk)
            i += len(chunk)
    out += b'EOF'
    open(path, 'wb').write(bytes(out))
    return len(out)


def main():
    os.makedirs(OUT, exist_ok=True)
    rows = load_rows()
    if '--check' in sys.argv or '--write' in sys.argv or '--ips' in sys.argv:
        parsed = parse_hex()
    else:
        io.open(HEX, 'w', encoding='utf-8').write(emit_hex(rows))
        parsed = [(a, rom[a - BASE:a - BASE + ln]) for a, ln, _t, _w in rows]
        print('strings.hex: %d strings -> %s' % (len(parsed), HEX))
        size = write_ips(parsed, IPS)
        print('items.ips  : %d bytes -> %s' % (size, IPS))
        return

    if '--check' in sys.argv:
        bad = 0
        for addr, data in parsed:
            cur = rom[addr - BASE:addr - BASE + len(data)]
            if cur != data:
                bad += 1
                if bad <= 5:
                    print('differs 0x%08X: rom %s / hex %s'
                          % (addr, ' '.join('%02X' % b for b in cur),
                             ' '.join('%02X' % b for b in data)))
        print('check: %d/%d strings identical' % (len(parsed) - bad, len(parsed)))
        return

    if '--write' in sys.argv:
        out = bytearray(rom)
        for addr, data in parsed:
            o = addr - BASE
            out[o:o + len(data)] = data
        open(PATCHED, 'wb').write(bytes(out))
        print('patched ROM -> %s (%d strings)' % (PATCHED, len(parsed)))

    size = write_ips(parsed, IPS)
    print('items.ips  : %d bytes -> %s' % (size, IPS))


main()
