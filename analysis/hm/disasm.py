"""Disassembler for the event script VM."""
from __future__ import annotations
from dataclasses import dataclass

from . import opcodes

ANCHOR_BYTES = 16


@dataclass
class Insn:
    addr: int
    op: int
    raw: bytes
    operand: int = None

    @property
    def name(self):
        return opcodes.name_of(self.op)

    def format(self):
        n = self.name
        a = "0x%08X" % self.addr
        if self.operand is None:
            return "%s  %s" % (a, n)
        if self.op == 0x21:
            return "%s  %-8s 0x%03X" % (a, n, self.operand)
        if 0x18 <= self.op <= 0x1E:
            return "%s  %-8s -> 0x%08X" % (a, n, self.operand)
        if self.op in (0x13, 0x14):
            return "%s  %-8s v%d" % (a, n, self.operand)
        return "%s  %-8s %d" % (a, n, self.operand)


def _operand(rom, addr, op):
    if op in (0x13, 0x14, 0x17, 0x21, 0x24):
        return rom.u32(addr + 1)
    if op == 0x22:
        return rom.u16(addr + 1)
    if op == 0x23:
        return rom.u8(addr + 1)
    if 0x18 <= op <= 0x1E:
        return rom.u32(addr + 1)
    return None


def disasm(rom, addr, count=20):
    out = []
    for _ in range(count):
        if not rom.has(addr, 1):
            break
        op = rom.u8(addr)
        size = opcodes.size_of(op)
        if not rom.has(addr, size):
            break
        out.append(Insn(addr, op, rom.bytes_at(addr, size), _operand(rom, addr, op)))
        addr += size
    return out


def evidence_bytes(rom, addr, n=ANCHOR_BYTES):
    avail = rom.size - (addr - 0x08000000)
    if avail <= 0:
        raise ValueError("address 0x%08X outside ROM" % addr)
    take = min(n, avail)
    return rom.bytes_at(addr, take).hex(), take < n


# ---- script-mode disassembly ----

KNOWN_OPS = set(opcodes.NAME.keys()) | set(opcodes.SIZE.keys())


class UnknownOpcode(Exception):
    def __init__(self, op, offset, addr):
        self.op = op
        self.offset = offset
        self.addr = addr
        super().__init__("unknown opcode 0x%02X at offset 0x%X" % (op, offset))


def _fmt_bytes(raw):
    return " ".join("%02x" % b for b in raw)


def disasm_script(rom, entry, code_bytes, calls=None):
    """Disassemble a single script's CODE payload.

    entry: one record from data/generated/scripts.json
    code_bytes: the CODE payload (excluding the 8-byte block header)
    calls: dict of "0xNN" -> label, from calls.json

    Yields text lines. Raises UnknownOpcode on an unrecognised opcode.
    Jump targets are resolved as OFFSETS relative to code_start.
    """
    calls = calls or {}
    base = int(entry["addr"], 16)
    code_off = entry["layout"]["code_off"]
    # CODE payload = ops_len:u32 + ops; offsets are relative to ops start
    code_start = base + code_off + 8 + 4
    n = len(code_bytes)
    i = 0
    out = []
    while i < n:
        op = code_bytes[i]
        masked = op & 0x7F
        if masked not in KNOWN_OPS:
            raise UnknownOpcode(op, i, code_start + i)
        size = opcodes.size_of(masked)
        if i + size > n:
            raise UnknownOpcode(op, i, code_start + i)
        raw = code_bytes[i:i + size]
        name = opcodes.name_of(masked)
        if masked == 0xFF:
            out.append("  %06X  %08X  %-24s %s" % (i, code_start + i, _fmt_bytes(raw), "fill (end of code)"))
            break
        if masked == 0x23:
            fmt = "push8     %d" % raw[1]
        elif masked == 0x22:
            fmt = "push16    %d" % int.from_bytes(raw[1:3], "little")
        elif masked == 0x17:
            fmt = "push32    0x%X" % int.from_bytes(raw[1:5], "little")
        elif masked == 0x21:
            cid = int.from_bytes(raw[1:5], "little")
            key = "0x%X" % cid
            label = calls.get(key)
            fmt = "call     0x%03X (%s)" % (cid, label if label else "unknown")
        elif 0x18 <= masked <= 0x1E:
            tgt = int.from_bytes(raw[1:5], "little")
            fmt = "%-8s ->offset 0x%X" % (name, tgt)
        elif masked == 0x24:
            idx = int.from_bytes(raw[1:5], "little")
            fmt = "switch    jump_table[%d]" % idx
        elif masked in (0x13, 0x14):
            fmt = "%-8s  v%d" % (name, int.from_bytes(raw[1:5], "little"))
        elif masked == 0x20:
            fmt = "end"
        else:
            fmt = name
        out.append("  %06X  %08X  %-24s %s" % (i, code_start + i, _fmt_bytes(raw), fmt))
        i += size
    return out, code_start, n
