"""Prints the raw hex of one text (dev tool).

usage: python texhex.py <rom> <scriptIndex> <textIndex>
"""
import struct
import sys

rom = open(sys.argv[1], 'rb').read()
INDEX = int(sys.argv[2])
TEXT = int(sys.argv[3])


def u32(address):
    return struct.unpack_from('<I', rom, address - 0x08000000)[0]


address = u32(0x080F8230 + INDEX * 4)
offset = address - 0x08000000
size = u32(address + 4)
pos = offset + 12
blob = b''
while pos < offset + 8 + size:
    tag = rom[pos:pos + 4]
    length = u32(0x08000000 + pos + 4)
    if tag == b'STR ':
        blob = rom[pos + 8:pos + 8 + length]
    pos += 8 + length
    if length % 2:
        pos += 1

count = struct.unpack_from('<I', blob, 0)[0]
base = 4 + count * 4
start = struct.unpack_from('<I', blob, 4 + TEXT * 4)[0]
stop = (struct.unpack_from('<I', blob, 4 + (TEXT + 1) * 4)[0]
        if TEXT + 1 < count else len(blob) - base)
raw = blob[base + start:base + stop]
print(' '.join('%02X' % byte for byte in raw))
