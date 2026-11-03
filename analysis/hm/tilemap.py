"""Tilemap decompression (custom RLE, type byte 0x70)."""
from __future__ import annotations

COMPRESSED_TYPES = (0x70,)


def unpack(rom, addr):
    """Decompress a tilemap at `addr`. Returns (bytes, info dict)."""
    type_byte = rom.u8(addr)
    size = rom.u8(addr + 1) | (rom.u8(addr + 2) << 8) | (rom.u8(addr + 3) << 16)
    if type_byte not in COMPRESSED_TYPES:
        raise ValueError("unsupported tilemap type 0x%02X at 0x%08X" % (type_byte, addr))
    out = bytearray(size)
    o = 0
    p = addr + 4
    while o < size:
        flags = rom.u8(p)
        p += 1
        for _ in range(8):
            if o >= size:
                break
            if flags & 0x80:
                lo, hi = rom.u8(p), rom.u8(p + 1)
                p += 2
                if o + 2 <= size:
                    out[o] = lo; out[o + 1] = hi; o += 2
                if o + 2 <= size:
                    out[o] = lo; out[o + 1] = hi; o += 2
            else:
                out[o] = rom.u8(p); out[o + 1] = rom.u8(p + 1)
                p += 2
                o += 2
            flags = (flags << 1) & 0xFF
    return bytes(out), {"type": "0x%02X" % type_byte, "decompressed_size": size, "consumed": p - addr}


def entries(data, w, h):
    """Yield tilemap entries as a list of rows of u16 values."""
    rows = []
    for y in range(h):
        base = y * w * 2
        rows.append([data[base + x * 2] | (data[base + x * 2 + 1] << 8) for x in range(w)])
    return rows


def decode_entry(v):
    """Split a GBA screen entry into (tile_index, hflip, vflip, palette)."""
    return (v & 0x3FF, (v >> 10) & 1, (v >> 11) & 1, (v >> 12) & 0xF)
