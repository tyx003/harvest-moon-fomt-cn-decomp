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
