"""Single-map rendering: tilemap -> text grid."""
from __future__ import annotations

from . import tilemap

# compact glyphs for tile kinds (by tile index bucket, purely visual)
GLYPHS = " .:-=+*#%@"


def load_map(maps_doc, index):
    for m in maps_doc.get("maps", []):
        if m["index"] == index:
            return m
    return None


def decode_map(rom, entry):
    """Return (rows, info). rows = list of list of u16 screen entries."""
    ptr = entry["ptrs"]["tilemap0"]
    if ptr in (None, "0x00000000"):
        return None, {"error": "no tilemap0 for this map"}
    addr = int(ptr, 16)
    data, info = tilemap.unpack(rom, addr)
    w, h = entry["width"], entry["height"]
    rows = tilemap.entries(data, w, h)
    info.update({"w": w, "h": h, "addr": ptr})
    return rows, info


def render_grid(rows, cols=64, mode="index"):
    """Text grid. mode: index | kind | filled."""
    out = []
    for y, row in enumerate(rows):
        cells = []
        for x, v in enumerate(row):
            if x >= cols:
                cells.append("..")
                break
            tidx = v & 0x3FF
            if mode == "index":
                cells.append("%04X" % v)
            elif mode == "kind":
                cells.append(GLYPHS[tidx % len(GLYPHS)])
            else:
                cells.append("  " if tidx == 0 else "██")
        out.append("%3d |%s" % (y, "".join(cells)))
    return "\n".join(out)


def stats(rows):
    n = sum(len(r) for r in rows)
    vals = set()
    zero = 0
    for r in rows:
        for v in r:
            vals.add(v & 0x3FF)
            if (v & 0x3FF) == 0:
                zero += 1
    return {"cells": n, "distinct_tiles": len(vals), "empty_cells": zero}
