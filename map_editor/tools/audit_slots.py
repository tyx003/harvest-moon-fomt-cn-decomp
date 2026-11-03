"""Audits whether each empty event script is really unused.

Checks four reference channels:
  1. direct 32-bit pointers to the script header
  2. terrain entries (eventId = 2 * script index)
  3. PLAY_SCRIPT (call 0x037) arguments
  4. exit ids (exitId / 4 == script index)

usage: python audit_slots.py <rom>
"""
import struct
import sys

rom = open(sys.argv[1], 'rb').read()
TABLE = 0x080F8230
MAP_TABLE = 0x105A24
MAP_ENTRIES = 66
MAP_STRIDE = 0x28
SCRIPT_COUNT = 1329
OPSIZE = {0x13: 5, 0x14: 5, 0x17: 5, 0x18: 5, 0x19: 5, 0x1A: 5, 0x1B: 5, 0x1C: 5,
          0x1D: 5, 0x1E: 5, 0x21: 5, 0x22: 3, 0x23: 2, 0x24: 5}


def u32(offset):
    return struct.unpack_from('<I', rom, offset)[0]


def script_code(index):
    pointer = u32(TABLE - 0x08000000 + index * 4)
    if pointer < 0x08000000:
        return None
    offset = pointer - 0x08000000
    if offset + 12 > len(rom):
        return None
    size = u32(offset + 4)
    pos = offset + 12
    code = None
    while pos < offset + 8 + size:
        tag = rom[pos:pos + 4]
        length = u32(pos + 4)
        if tag == b'CODE':
            code = rom[pos + 8:pos + 8 + length][4:]
        pos += 8 + length
        if length % 2:
            pos += 1
    return code


def references(index, address):
    hits = []
    needle = struct.pack('<I', address)
    start = 0
    while True:
        found = rom.find(needle, start)
        if found < 0:
            break
        if found != TABLE - 0x08000000 + index * 4:
            hits.append('pointer@0x%06X' % found)
        start = found + 1
    return hits


def main():
    empties = []
    for i in range(SCRIPT_COUNT):
        code = script_code(i)
        if code is None:
            continue
        if all(b in (0x00, 0x20) for b in code):
            empties.append((i, u32(TABLE - 0x08000000 + i * 4)))

    # terrain event ids of every map
    terrain_events = {}
    exit_ids = set()
    for m in range(MAP_ENTRIES):
        entry = MAP_TABLE + m * MAP_STRIDE  # file offset already
        w, h = struct.unpack_from('<HH', rom, entry + 0x20)
        tdata, tmap = struct.unpack_from('<2I', rom, entry + 0x18)
        if tdata == 0 or tmap == 0:
            continue
        moff, doff = tmap - 0x08000000, tdata - 0x08000000
        if moff + w * h > len(rom):
            continue
        for cell in range(w * h):
            idx = rom[moff + cell]
            attr_off = doff + idx * 4
            if attr_off + 4 > len(rom):
                continue
            attr = u32(attr_off)
            event = attr >> 16
            flags = attr & 0xFFFF
            if event:
                terrain_events.setdefault(event, []).append((m, cell))
            if event == 0 and flags > 2:
                exit_ids.add(flags)

    # PLAY_SCRIPT arguments
    play_targets = {}
    for i in range(SCRIPT_COUNT):
        code = script_code(i)
        if not code:
            continue
        pos = 0
        while pos < len(code):
            op = code[pos] & 0x7F
            size = OPSIZE.get(op, 1)
            if op == 0x21 and pos + 5 <= len(code):
                func = u32(0) if False else struct.unpack_from('<I', code, pos + 1)[0]
                if func == 0x037:
                    if pos >= 4 and (code[pos - 4] & 0x7F) == 0x22:
                        play_targets.setdefault(struct.unpack_from('<H', code, pos - 3)[0], []).append(i)
                    elif pos >= 3 and (code[pos - 2] & 0x7F) == 0x23:
                        play_targets.setdefault(code[pos - 1], []).append(i)
            pos += size

    print('empty event scripts: %d' % len(empties))
    print('%-5s %-10s %-22s %-14s %-18s %s' % ('idx', 'address', 'pointers', 'terrain event',
                                                'PLAY_SCRIPT from', 'exit ids'))
    for index, address in empties:
        event = 2 * index
        terrain = terrain_events.get(event, [])
        plays = play_targets.get(index, [])
        exits = sorted({e for e in exit_ids if e // 4 == index})
        print('%-5d 0x%08X %-22s %-14s %-18s %s' % (
            index, address,
            ','.join(references(index, address)) or 'none',
            ('%d map(s)' % len(terrain)) if terrain else 'none',
            ','.join('#%d' % p for p in plays) or 'none',
            ','.join('0x%04X' % e for e in exits) or 'none'))
    return 0


if __name__ == '__main__':
    sys.exit(main())
