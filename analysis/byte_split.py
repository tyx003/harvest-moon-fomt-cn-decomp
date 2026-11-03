"""Replace a byte range inside a .byte asm block, preserving label lines.

Usage: python analysis/byte_split.py <anchor-label> <anchor-offset> <fn-offset> <size> <cpp.cc>
"""
import io
import re
import sys

ROOT = 'D:/Gba'
BASE = ROOT + '/analysis/tmp_mig2/ce_base.cc'
OUT = ROOT + '/src/code_entities.cc'
LF = chr(10)
ESC = chr(92) + 'n'

anchor, anchor_off, fn_off, size = (sys.argv[1], int(sys.argv[2], 16),
                                    int(sys.argv[3], 16), int(sys.argv[4], 16))
cpp = io.open(sys.argv[5], encoding='utf-8').read().rstrip(LF)

lines = io.open(BASE, encoding='utf-8', newline='').read().split(LF)
target = '"' + anchor + ':' + ESC + '"'
ai = next(i for i, l in enumerate(lines) if l.strip() == target)
start = ai
while not lines[start].startswith('asm("'):
    start -= 1
end = start
while not lines[end].rstrip().endswith(');'):
    end += 1

rel = fn_off - anchor_off
assert rel >= 0 and rel % 2 == 0 and size % 2 == 0

data = bytearray()
notes = []
for i in range(ai + 1, end):
    s = lines[i].strip()
    if s.startswith('".byte'):
        data += bytes(int(x, 16) for x in re.findall(r'0x([0-9A-Fa-f]{2})', s))
    elif s in ('".syntax divided' + ESC + '"', '".syntax unified' + ESC + '"'):
        continue
    else:
        notes.append((len(data), lines[i]))
assert rel + size <= len(data), 'range outside payload (%d bytes)' % len(data)


def byte_lines(bs):
    return ['    ".byte ' + ', '.join('0x%02X' % b for b in bs[i:i + 12]) + ESC + '"'
            for i in range(0, len(bs), 12)]


def emit_range(lo, hi):
    out = []
    cur = lo
    for off, line in notes:
        if lo < off < hi:
            if off > cur:
                out += byte_lines(data[cur:off])
            out.append(line)
            cur = off
    if hi > cur:
        out += byte_lines(data[cur:hi])
    return out


new = list(lines[start:ai])
new.append('    "' + anchor + ':' + ESC + '"')
new += emit_range(0, rel)
new.append('    ".syntax divided' + ESC + '");')
new.append(cpp)
if len(data) > rel + size:
    new.append('asm(".syntax unified' + ESC + '"')
    new.append('    ".align 2, 0' + ESC + '"')
    new += emit_range(rel + size, len(data))
    new.append('    ".syntax divided' + ESC + '");')
out = lines[:start] + new + lines[end + 1:]
io.open(OUT, 'w', encoding='utf-8', newline='').write(LF.join(out))
print('anchor 0x%X payload %d notes %d converted [0x%X,0x%X)' %
      (anchor_off, len(data), len(notes), fn_off, fn_off + size))
