"""Extracts the `blit(ctx, piece, x, y)` call sites from an objdump listing.

usage: python blitscan.py <objdump.txt> <rom>
"""
import re
import struct
import sys

path = sys.argv[1]
rom = open(sys.argv[2], 'rb').read()
lines = open(path, encoding='utf-8', errors='replace').read().splitlines()


def resolve_literal(instr_address, imm):
    """Thumb `ldr rX, [pc, #imm]`: literal at ((addr + 4) & ~3) + imm."""
    base = (instr_address + 4) & ~3
    offset = base + imm - 0x08000000
    if offset + 4 > len(rom):
        return None
    return struct.unpack_from('<I', rom, offset)[0]


rows = []
for i, line in enumerate(lines):
    if not re.search(r'bl\s+0x80a5610', line):
        continue
    call_address = int(line.split(':')[0].strip(), 16)
    x = None
    y = None
    literal = None
    for w in reversed(lines[max(0, i - 10):i]):
        m = re.search(r'ldr\s+r1, \[pc, #(\d+)\]', w)
        if m and literal is None:
            instr_address = int(w.split(':')[0].strip(), 16)
            literal = resolve_literal(instr_address, int(m.group(1)))
        m = re.search(r'movs\s+r2, #(\d+)', w)
        if m and x is None:
            x = int(m.group(1))
        m = re.search(r'movs\s+r3, #(\d+)', w)
        if m and y is None:
            y = int(m.group(1))
    rows.append((call_address, literal, x, y))

print('blit call sites: %d' % len(rows))
for call_address, literal, x, y in rows:
    print('  0x%08X  piece 0x%08X  x=%-3s y=%s' % (call_address, literal or 0, x, y))
