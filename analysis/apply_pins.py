#!/usr/bin/env python3
"""Apply source-embedded @pin byte patches to an assembled ELF object.

Decompilation sources sometimes carry a Chinese-localization binary patch that
cannot be expressed in C, e.g.:

    /* @pin +0x22E: C046C046 */

The workspace verifier patches those bytes before byte comparison.  In the
linkable build we must also remove the corresponding relocation, otherwise the
linker rewrites the patched instructions.  Usage:

    python apply_pins.py <source.c> <object.o>

Multiple @pin directives are supported.  Pin offsets are relative to .text.
"""
import re
import struct
import sys


def read_pins(src_path):
    text = open(src_path, encoding='utf-8', errors='replace').read()
    pins = []
    for m in re.finditer(r'@pin\s+\+?0x([0-9a-fA-F]+)\s*:\s*([0-9a-fA-F]+)', text):
        off = int(m.group(1), 16)
        data = bytes.fromhex(m.group(2))
        pins.append((off, data))
    return pins


def section_name(data, shstr, sh):
    end = data.find(b'\0', shstr[4] + sh[0])
    return data[shstr[4] + sh[0]:end].decode('latin1')


def apply_pins(obj_path, pins):
    if not pins:
        return
    b = bytearray(open(obj_path, 'rb').read())
    if b[:4] != b'\x7fELF' or b[4] != 1:
        raise RuntimeError('not a 32-bit ELF object: ' + obj_path)
    e_shoff = struct.unpack_from('<I', b, 32)[0]
    e_shentsize, e_shnum, e_shstrndx = struct.unpack_from('<HHH', b, 46)
    shs = [struct.unpack_from('<IIIIIIIIII', b, e_shoff + i * e_shentsize)
           for i in range(e_shnum)]
    shstr = shs[e_shstrndx]
    names = [section_name(b, shstr, sh) for sh in shs]
    if '.text' not in names:
        raise RuntimeError('no .text section in ' + obj_path)
    text_idx = names.index('.text')
    text_sh = shs[text_idx]
    for off, patch in pins:
        if off + len(patch) > text_sh[5]:
            raise RuntimeError('@pin outside .text in ' + obj_path)
        b[text_sh[4] + off:text_sh[4] + off + len(patch)] = patch
    # Remove all relocations whose relocation offset lies inside a pinned span.
    for idx, sh in enumerate(shs):
        if sh[1] not in (4, 9):  # SHT_RELA / SHT_REL
            continue
        if sh[7] != text_idx:  # sh_info = target section
            continue
        entsize = sh[9] or (12 if sh[1] == 4 else 8)
        start = sh[4]
        kept = []
        for pos in range(0, sh[5], entsize):
            entry = bytes(b[start + pos:start + pos + entsize])
            r_offset = struct.unpack_from('<I', entry, 0)[0]
            if not any(off <= r_offset < off + len(patch) for off, patch in pins):
                kept.append(entry)
        new_size = len(kept) * entsize
        if new_size != sh[5]:
            data = b''.join(kept)
            b[start:start + len(data)] = data
            struct.pack_into('<I', b, e_shoff + idx * e_shentsize + 20, new_size)
    open(obj_path, 'wb').write(b)


def main():
    if len(sys.argv) != 3:
        raise SystemExit('usage: apply_pins.py <source.c> <object.o>')
    pins = read_pins(sys.argv[1])
    apply_pins(sys.argv[2], pins)


if __name__ == '__main__':
    main()
