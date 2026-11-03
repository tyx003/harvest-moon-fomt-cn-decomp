"""ROM access layer."""
from __future__ import annotations
import hashlib
from pathlib import Path

BASE = 0x08000000


class Rom:
    """Read-only ROM image with address-based accessors."""

    def __init__(self, path):
        self.path = Path(path)
        self.data = self.path.read_bytes()
        self.sha1 = hashlib.sha1(self.data).hexdigest()
        self.size = len(self.data)

    def _off(self, addr):
        off = addr - BASE
        if off < 0 or off >= self.size:
            raise ValueError("address 0x%08X outside ROM" % addr)
        return off

    def has(self, addr, n):
        off = addr - BASE
        return off >= 0 and off + n <= self.size

    def bytes_at(self, addr, n):
        off = self._off(addr)
        if off + n > self.size:
            raise ValueError("read 0x%X bytes at 0x%08X runs past EOF" % (n, addr))
        return self.data[off:off + n]

    def u8(self, addr):
        return self.data[self._off(addr)]

    def u16(self, addr):
        return int.from_bytes(self.bytes_at(addr, 2), "little")

    def u32(self, addr):
        return int.from_bytes(self.bytes_at(addr, 4), "little")

    def __repr__(self):
        return "<Rom %s %d bytes sha1=%s...>" % (self.path.name, self.size, self.sha1[:12])


def load(path):
    return Rom(path)
