"""Data generators: ROM -> data/generated/*.json

Only tables that do NOT depend on address mapping are implemented so far:
  - opcodes_sizes.json   (operand sizes, validated against all scripts)
"""
from __future__ import annotations
import json
from pathlib import Path

from . import opcodes

SCRIPT_TABLE = 0x080F8230
SCRIPT_COUNT = 1329


def iter_scripts(rom):
    for idx in range(1, SCRIPT_COUNT):
        if not rom.has(SCRIPT_TABLE + idx * 4, 4):
            break
        base = rom.u32(SCRIPT_TABLE + idx * 4)
        if not rom.has(base, 8):
            continue
        if rom.bytes_at(base, 4) != b"RIFF":
            continue
        size = rom.u32(base + 4)
        yield idx, base, size


def _code_payload(rom, base, size):
    p = base + 12
    end = base + size
    while p < end - 8:
        tag = rom.bytes_at(p, 4)
        ln = rom.u32(p + 4)
        if tag == b"CODE":
            return rom.bytes_at(p + 12, ln - 4)
        p += 8 + ln + (ln & 1)
    return None


def gen_opcodes_sizes(rom):
    """Return (doc, stats). Validates the size table against every script."""
    parsed = 0
    overrun = 0
    mismatch = 0
    bad_scripts = []
    for idx, base, size in iter_scripts(rom):
        ops = _code_payload(rom, base, size)
        if ops is None:
            continue
        i = 0
        ok = True
        while i < len(ops):
            op = ops[i] & 0x7F
            n = opcodes.size_of(op)
            if i + n > len(ops):
                ok = False
                overrun += 1
                bad_scripts.append({"script": idx, "at": i, "op": "0x%02X" % op})
                break
            i += n
        if ok and i == len(ops):
            parsed += 1
        else:
            mismatch += 1
    doc = {
        "opcodes": {
            "0x%02X" % op: {
                "name": opcodes.name_of(op),
                "size": opcodes.size_of(op),
                "category": opcodes.category_of(op),
            }
            for op in sorted(set(list(opcodes.NAME.keys()) + list(opcodes.SIZE.keys())))
        },
        "size_table": {"0x%02X" % op: n for op, n in sorted(opcodes.SIZE.items())},
    }
    stats = {
        "scripts_parsed": parsed,
        "scripts_failed": mismatch,
        "operand_overruns": overrun,
        "bad_examples": bad_scripts[:10],
    }
    return doc, stats
