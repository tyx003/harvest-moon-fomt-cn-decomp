"""Event script text decoding (STR block)."""
from __future__ import annotations

from pathlib import Path

GLYPH_TABLE = 0x0877B76C   # u16 per k; 0xFFFF = no glyph
SCRIPT_TABLE = 0x080F8230

TERM = 0x00          # single NUL = end of string
CTRL = 0x05          # control prefix: 0x05 XX = line break, consumes both bytes


class GlyphMap:
    """k -> glyph id -> char, loaded from data/generated/glyphs.csv."""

    def __init__(self, rom, csv_path):
        self.rom = rom
        self.g2c = {}
        for line in Path(csv_path).read_text(encoding="utf-8").splitlines():
            if not line or line.startswith("#") or line.startswith("index,"):
                continue
            i = line.find(",")
            if i <= 0:
                continue
            try:
                self.g2c[int(line[:i])] = line[i + 1:]
            except ValueError:
                pass
        self._k2c = {}

    def glyph_of_k(self, k):
        v = self.rom.u16(GLYPH_TABLE + k * 2)
        return None if v == 0xFFFF else v

    def char_of_k(self, k):
        if k in self._k2c:
            return self._k2c[k]
        g = self.glyph_of_k(k)
        c = None if g is None else self.g2c.get(g)
        self._k2c[k] = c
        return c


def k_from_bytes(hi, lo):
    if 0x81 <= hi <= 0x9F:
        return (hi - 0x81) * 189 + (lo - 0x40)
    if 0xE0 <= hi <= 0xEA:
        return (hi - 0xC1) * 189 + (lo - 0x40)
    return None


def decode(data, glyphs):
    """Decode one string. Returns (text, unknown_count)."""
    out = []
    unknown = 0
    i = 0
    n = len(data)
    while i < n:
        b = data[i]
        if b == TERM:
            break
        if b == CTRL:
            nxt = data[i + 1] if i + 1 < n else 0
            if nxt == 0:
                break          # 0x05 0x00 == end of string
            i += 2
            out.append("\n")
            continue
        if b in (0x0D, 0x0A):
            i += 1
            continue
        if b < 0x80:
            out.append(chr(b))
            i += 1
            continue
        if i + 1 >= n:
            break
        k = k_from_bytes(b, data[i + 1])
        if k is None:
            out.append("?")
            i += 2
            continue
        c = glyphs.char_of_k(k)
        if c is None:
            out.append("\u25a1")
            unknown += 1
        else:
            out.append(c)
            if c == "\u25a1":
                unknown += 1
        i += 2
    return "".join(out), unknown


def blocks(rom, base, size):
    out = {}
    p = base + 12
    end = base + size
    while p < end - 8:
        tag = rom.bytes_at(p, 4).decode("latin-1").strip()
        ln = rom.u32(p + 4)
        out[tag] = (p - base, ln)
        p += 8 + ln + (ln & 1)
    return out


def script_strings(rom, glyphs, index):
    """Return (list of str, list of unknown counts, info dict)."""
    base = rom.u32(SCRIPT_TABLE + index * 4)
    if not rom.has(base, 8) or rom.bytes_at(base, 4) != b"RIFF":
        raise ValueError("script %d at 0x%08X is not a RIFF script" % (index, base))
    size = rom.u32(base + 4)
    bl = blocks(rom, base, size)
    if "STR" not in bl:
        return [], [], {"base": base, "size": size, "count": 0}
    off, ln = bl["STR"]
    s = base + off + 8
    count = rom.u32(s)
    offs = [rom.u32(s + 4 + i * 4) for i in range(count)]
    data_start = s + 4 + count * 4
    data_len = ln - 4 - count * 4
    texts, unknowns = [], []
    for i in range(count):
        a = offs[i]
        b = offs[i + 1] if i + 1 < count else data_len
        raw = rom.bytes_at(data_start + a, max(0, b - a))
        t, u = decode(raw, glyphs)
        texts.append(t)
        unknowns.append(u)
    return texts, unknowns, {"base": base, "size": size, "count": count, "str_len": ln}
