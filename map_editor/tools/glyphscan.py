"""Dumps the glyph indices behind one script's strings (ASCII only, dev tool).

usage: python glyphscan.py <rom> <scriptIndex>
Prints one line per character: key, glyph id and the OCR codepoint.
"""
import re
import struct
import sys

ROM = sys.argv[1]
INDEX = int(sys.argv[2])
rom = open(ROM, 'rb').read()

src = open('D:/Gba/map_editor/src/data_glyphs.inc', encoding='utf-8').read()
ocr = {}
pattern = re.compile(r'\{(\d+),\s*"((?:[^"\\]|\\.)*)"\}')
for match in pattern.finditer(src):
    ocr[int(match.group(1))] = match.group(2)

BASE = 0x77B76C
COUNT = 7850
table = [struct.unpack_from('<H', rom, BASE + i * 2)[0] for i in range(COUNT)]


def key_of(hi, lo):
    if 0x81 <= hi <= 0x9F:
        return (hi - 0x81) * 189 + (lo - 0x40)
    if 0xE0 <= hi <= 0xEA:
        return (hi - 0xC1) * 189 + (lo - 0x40)
    return -1


def u32(address):
    return struct.unpack_from('<I', rom, address - 0x08000000)[0]


TB = 0x080F8230


def texts_of(index):
    address = u32(TB + index * 4)
    offset = address - 0x08000000
    size = u32(address + 4)
    pos = offset + 12
    chunks = {}
    while pos < offset + 8 + size:
        tag = rom[pos:pos + 4]
        length = u32(0x08000000 + pos + 4)
        chunks[tag] = rom[pos + 8:pos + 8 + length]
        pos += 8 + length
        if length % 2:
            pos += 1
    blob = chunks.get(b'STR ', b'')
    if len(blob) < 12:
        return []
    count = struct.unpack_from('<I', blob, 0)[0]
    base = 4 + count * 4
    out = []
    for i in range(count):
        start = struct.unpack_from('<I', blob, 4 + i * 4)[0]
        stop = (struct.unpack_from('<I', blob, 4 + (i + 1) * 4)[0]
                if i + 1 < count else len(blob) - base)
        out.append(blob[base + start:base + stop])
    return out


def describe(glyph):
    text = ocr.get(glyph, '?')
    if text == '?':
        return 'NO-OCR'
    codes = []
    for ch in text:
        codes.append('%04X' % ord(ch))
    return '+'.join(codes)


for text_index, raw in enumerate(texts_of(INDEX)):
    print('TEXT %d' % text_index)
    j = 0
    while j < len(raw):
        byte = raw[j]
        if byte == 0x05 and j + 1 < len(raw) and raw[j + 1] == 0:
            print('  END')
            break
        if byte == 0x0D:
            print('  BR')
            j += 1
            continue
        if byte < 0x81:
            print('  ascii %02X' % byte)
            j += 1
            continue
        key = key_of(byte, raw[j + 1]) if j + 1 < len(raw) else -1
        glyph = table[key] if 0 <= key < COUNT else -1
        print('  key %d glyph %d -> %s' % (key, glyph, describe(glyph)))
        j += 2
