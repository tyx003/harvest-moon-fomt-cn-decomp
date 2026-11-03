"""Reference dumper: decompresses every map block with the authoritative Python
implementation (ref/fomt/tools/scripts/decompress.py) so the C++ port can be
compared byte for byte.

usage: python dump_ref.py <rom> <out-prefix>
"""
import hashlib
import struct
import sys

sys.path.insert(0, 'D:/Gba/ref/fomt/tools/scripts')
import decompress  # noqa: E402


def find_table(rom):
    pattern = bytes.fromhex('88004018c000')
    i = 0
    while True:
        i = rom.find(pattern, i)
        if i < 0:
            return None
        if rom[i + 8:i + 10] == b'\x40\x18' and rom[i + 10:i + 12] == b'\x70\x47':
            imm = rom[i + 6]
            pc = i + 6 + 4
            literal = (pc & ~3) + imm * 4
            base = struct.unpack_from('<I', rom, literal)[0]
            if 0x08000000 <= base < 0x08000000 + len(rom):
                return base
        i += 1


def entry_ok(rom, off):
    if off + 0x28 > len(rom):
        return None
    p = [struct.unpack_from('<I', rom, off + k * 4)[0] for k in range(8)]
    w, h = struct.unpack_from('<HH', rom, off + 0x20)
    if not (8 <= w <= 256 and 8 <= h <= 256):
        return None
    valid = sum(1 for q in p[:6] if 0x08000000 <= q < 0x08000000 + len(rom))
    if valid < 5:
        return None
    if p[6] or p[7]:
        n = w * h
        if not (0x08000000 <= p[6] < 0x08000000 + len(rom) - 4):
            return None
        if not (0x08000000 <= p[7] < 0x08000000 + len(rom) - n):
            return None
    return p, w, h


def main():
    rom_path, prefix = sys.argv[1], sys.argv[2]
    rom = open(rom_path, 'rb').read()
    base = find_table(rom)
    if base is None:
        sys.exit('table not found')
    entries = []
    while True:
        off = base - 0x08000000 + len(entries) * 0x28
        parsed = entry_ok(rom, off)
        if not parsed:
            break
        entries.append(parsed[0])

    binary = open(prefix + '.bin', 'wb')
    manifest = open(prefix + '.txt', 'w')
    total = 0
    for i, pointers in enumerate(entries):
        for k in range(6):
            pointer = pointers[k]
            if not pointer:
                continue
            try:
                data, _, _ = decompress.unpack(rom, pointer - 0x08000000)
            except Exception:
                continue
            binary.write(data)
            manifest.write('%d %d %d %s\n' % (i, k, len(data), hashlib.sha1(data).hexdigest()))
            total += len(data)
    binary.close()
    manifest.close()
    print('base=%08X entries=%d bytes=%d' % (base, len(entries), total))


if __name__ == '__main__':
    main()
