#!/usr/bin/env python3
"""extract_maps.py -- 从 HMCN（牧场物语：矿石镇的伙伴们 中文版）ROM 提取地图与图块。

只读 ROM；用纯 Python 复刻了编辑器里的 popuri 解压器（C++ 版在
map_editor/src/popuri.cpp，算法逐分支对齐），所以不需要编译 C++ 也能导出。

────────────────────────────────────────────────────────────────────────
结构（反编译/编辑器里已确认）
────────────────────────────────────────────────────────────────────────
gMapTable @ 0x08105A24，66 项 × 0x28 字节（MapEntry）：

  +00 u32 tiles       图块块（popuri 压缩）→ 解压 0x8000 字节
                      = 1024 个 8×8 的 4bpp tile，每 tile 32 字节
  +04 u32 palette     调色板块（popuri）→ 解压 0x1E0 字节
                      = 15 个 16 色调色板（RGB555，小端 u16）
  +08 u32 palette2    备用调色板块（同上）
  +0C u32 layer1      图层 1（popuri）→ 解压 width*height*2 字节（u16 网格）
  +10 u32 layer2      图层 2
  +14 u32 layer3      图层 3（部分地图为 0 = 无第三层）
  +18 u32 terrain     地形数据表（**未压缩**）TerrainEntry[] = {u16 flags; u16 eventId}
  +1C u32 terrainMap  地形图（**未压缩**）width*height 字节，索引 terrain[]
  +20 u16 width       宽（格）
  +22 u16 height      高（格）
  +24 u8  indoor      0 = 室外，1 = 室内（+25..+27 是填充）

图块（tile）数据：
  4bpp，每像素 4 bit。每 tile 8 行 × 4 字节 = 32 字节；
  每字节低 nibble 是左边像素、高 nibble 是右边像素。
  调色板颜色 = pal[group*16 + nibble]（这里 group 从 1 起，见下）。

图层网格项（GBA screen entry，u16）：
  bits 0-9    tile 索引（0..1023）
  bit  10     水平翻转
  bit  11     垂直翻转
  bits 12-15  调色板组（1..15 → palette 块的第 group-1 组）
  0x03FF      空（不画）；空项的调色板组恒为 0。
  实测全 66 张地图 61.9 万个格子里，非空且 group==0 的只有 33 个
  （编辑器把 group 0 当“全局调色板”，来自外部 mGBA 调色板转储）。
  本工具对 group 0 回退到第 1 组。

叠放顺序：layer1（底）→ layer2 → layer3；layer2/3 的 nibble==0 视为透明。
（见 map_editor/src/render.cpp 的 renderMap()。）

压缩格式 popuri：
  首字节 0x70；紧接着 3 字节小端 = 解压后长度（最大 0x40000）。
  数据按位读取：1 字节 format = lzss | atom<<3 | diff<<5
      lzss 0..4  LZSS 变体（0-3 带距离阶梯表，4 = 纯字面量）
      atom 0=8bit 原样 1=4bit Huffman（每字节两个符号）2=8bit Huffman
      diff 0..4 差分还原（1=半字节累加，2=字节累加，3/4=u16 累加）
  逐分支与 src/popuri.cpp 相同。

────────────────────────────────────────────────────────────────────────
用法
────────────────────────────────────────────────────────────────────────
  python extract_maps.py                                # 自动找 HMCN.gba → ./maps
  python extract_maps.py HMCN.gba maps
  python extract_maps.py --rom HMCN.gba --out maps --maps 0-10 --layers --raw

输出（<out>/）：
  maps.json             地图表元数据（索引/尺寸/indoor/各块指针）
  mapNN.png             三层合成图（每格 8×8 像素）
  mapNN_tiles.png       tileset 预览（1024 个 tile 排成 32×32，用调色板组 1）
  mapNN_layer1.png ...  单层图（--layers）
  mapNN_tiles.bin       解压后的 tiles（0x8000）（--raw）
  mapNN_pal.bin / pal2  解压后的调色板（0x1E0）（--raw）
  mapNN_layerN.bin      解压后的图层 u16 数组（--raw）

依赖：numpy（渲染用）；PNG 由内置的小写出器生成（zlib），不需要 PIL。
"""

from __future__ import annotations

import argparse
import json
import os
import struct
import sys
import zlib

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))

# ── ROM 地址 ────────────────────────────────────────────────────────────
ROM_BASE = 0x08000000
MAP_TABLE = 0x08105A24          # gMapTable
MAP_COUNT = 66
MAP_SIZE = 0x28

# 解压后各块的固定大小
TILES_SIZE = 0x8000             # 1024 × 32 字节
PALETTE_SIZE = 0x1E0            # 15 × 16 色 × 2 字节
EMPTY_TILE = 0x03FF


def parse_range(text):
    """解析 "0-65" / "0,2,5-9" 这种范围写法。"""
    out = []
    for part in text.split(","):
        part = part.strip()
        if not part:
            continue
        if "-" in part:
            a, b = part.split("-", 1)
            out.extend(range(int(a), int(b) + 1))
        else:
            out.append(int(part))
    return out


def find_rom(arg):
    """确定 ROM 路径：--rom > $HMCN_ROM > ./HMCN.gba > 脚本上两级。"""
    if arg:
        return arg
    for cand in (os.environ.get("HMCN_ROM"),
                 os.path.join(os.getcwd(), "HMCN.gba"),
                 os.path.abspath(os.path.join(HERE, "..", "..", "HMCN.gba"))):
        if cand and os.path.isfile(cand):
            return cand
    return "HMCN.gba"


# ═══════════════════════════════════════════════════════════════════════
# popuri 解压（逐分支对应 map_editor/src/popuri.cpp）
# ═══════════════════════════════════════════════════════════════════════
class _BitReader:
    """按位读取（大端位序）；每 32 位从流里取一个小端字。"""

    def __init__(self, data, offset):
        self.data = data
        self.size = len(data)
        self.offset = offset
        self.start = offset
        self.word = 0
        self.bits = 0
        self.overran = False

    def _next_word(self):
        value = 0
        for i in range(4):
            if self.offset + i < self.size:
                value |= self.data[self.offset + i] << (8 * i)
            else:
                self.overran = True
        self.offset += 4
        return value

    def read(self, num):
        value = (self.word >> (32 - num)) & 0xFFFFFFFF if num else 0
        self.bits -= num
        if self.bits < 0:
            new_word = self._next_word()
            self.word = (new_word << (-self.bits)) & 0xFFFFFFFF
            self.bits += 32
            return (value | (new_word >> self.bits)) & 0xFFFFFFFF
        self.word = (self.word << num) & 0xFFFFFFFF
        return value

    def consumed(self):
        return self.offset - self.start


def _build_huffman_tree(read, bits):
    """构建 Huffman 树（与 C++ 相同的节点布局）；失败返回 None。

    节点是 32 位：低 16 位 child0、高 16 位 child1；0x80000000 标记叶子。
    逐个路径长度（1..2*bits）读：该长度下的叶子数量、然后每个叶子的值。
    """
    tree = [0xFFFFFFFF]           # root
    current = 0
    total = 0
    for path_bits in range(bits * 2):
        count = read.read(bits)
        total += count
        if total > (1 << bits):
            return None
        current <<= 1
        for _ in range(count):
            node = 0
            for p in range(path_bits):
                if node >= len(tree):
                    return None
                huff_bit = (current >> (path_bits - p)) & 1
                shift = huff_bit * 16
                child = (tree[node] >> shift) & 0xFFFF
                if child == 0xFFFF:
                    child = len(tree)
                    tree.append(0xFFFFFFFF)
                    tree[node] = ((tree[node] & ~(0xFFFF << shift))
                                  | (child << shift)) & 0xFFFFFFFF
                elif child >= len(tree):
                    return None
                node = child
            if node >= len(tree) or len(tree) > 0xFFFF:
                return None
            leaf = len(tree)
            tree.append(0x80000000 | read.read(bits))
            shift = (current & 1) * 16
            tree[node] = ((tree[node] & ~(0xFFFF << shift))
                          | (leaf << shift)) & 0xFFFFFFFF
            current += 1
    # 不允许还有没填的分支
    for node in tree:
        if (node & 0xFFFF0000) == 0xFFFF0000 or (node & 0xFFFF) == 0xFFFF:
            return None
    return tree


def _huffman_decode(read, tree):
    node = 0
    for _ in range(4096):
        if tree[node] & 0x80000000:
            return tree[node] & 0x7FFFFFF
        bit = read.read(1)
        node = (tree[node] >> (bit * 16)) & 0xFFFF
        if node >= len(tree):
            return None
    return None


class _RawAtoms:
    """每个字节原样读 8 bit。"""

    def __init__(self, read):
        self.read = read

    def byte(self):
        return self.read.read(8) & 0xFF


class _Huff4Atoms:
    """4bit Huffman：每字节读两个符号（高半字节在前）。"""

    def __init__(self, read):
        self.read = read
        self.tree = _build_huffman_tree(read, 4)

    @property
    def ok(self):
        return self.tree is not None

    def byte(self):
        hi = _huffman_decode(self.read, self.tree)
        lo = _huffman_decode(self.read, self.tree)
        return ((hi << 4) | lo) & 0xFF


class _Huff8Atoms:
    """8bit Huffman：一个符号就是一字节。"""

    def __init__(self, read):
        self.read = read
        self.tree = _build_huffman_tree(read, 8)

    @property
    def ok(self):
        return self.tree is not None

    def byte(self):
        return _huffman_decode(self.read, self.tree) & 0xFF


class _Out:
    def __init__(self, expected):
        self.expected = expected
        self.data = bytearray()
        self.failed = False

    def literal(self, value):
        self.data.append(value)

    def lookup(self, distance, length):
        """复制回溯：从 distance 字节前开始逐字节拷贝（可重叠）。"""
        if distance == 0 or distance > len(self.data):
            self.failed = True
            return
        for _ in range(length):
            self.data.append(self.data[len(self.data) - distance])

    def run(self, value, length):
        self.data.extend([value] * length)

    def done(self):
        return len(self.data) >= self.expected


def _decode_ladder(read, count):
    """距离阶梯表：每项 4bit 的额外位数，起始偏移逐项累加。"""
    out = []
    offset = 1
    for _ in range(count):
        bits = read.read(4) + 1
        out.append((offset, bits))
        offset += 1 << bits
    return out


def _read_vli(read, bits):
    """变长整数：每 atom 的高 bits-1 位是数据，最低位是“继续”标志。"""
    result = 0
    for _ in range(64):
        atom = read.read(bits)
        result = (result << (bits - 1)) + (atom >> 1)
        if (atom & 1) == 0:
            return result
    return None


def _lzss0(read, atoms, out):
    ladder = _decode_ladder(read, 2)
    while not out.done():
        method = read.read(2)
        if method == 2:                        # 长度 ≤64 的字面量串
            for _ in range(1 + read.read(6)):
                out.literal(atoms.byte())
        elif method == 3:                      # 长度 ≤65 的重复字节
            size = 2 + read.read(6)
            value = read.read(8) & 0xFF
            out.run(value, size)
        else:                                  # 回溯
            dist = ladder[method][0] + read.read(ladder[method][1])
            size = 3 + read.read(6)
            if dist > len(out.data):
                return False
            out.lookup(dist, size)
        if out.failed:
            return False
    return True


def _lzss1(read, atoms, out):
    ladder = _decode_ladder(read, 4)
    while not out.done():
        if read.read(1) == 0:
            out.literal(atoms.byte())
        else:
            idx = read.read(2)
            dist = ladder[idx][0] + read.read(ladder[idx][1])
            size = 3 + read.read(4)
            if dist > len(out.data):
                return False
            out.lookup(dist, size)
        if out.failed:
            return False
    return True


def _lzss2(read, atoms, out):
    ladder = _decode_ladder(read, 7)
    while not out.done():
        if read.read(1) == 0:
            out.literal(atoms.byte())
        else:
            idx = read.read(3)
            if idx < 7:
                dist = ladder[idx][0] + read.read(ladder[idx][1])
                size = 3 + read.read(4)
                if dist > len(out.data):
                    return False
                out.lookup(dist, size)
            else:
                count = _read_vli(read, 4)
                if count is None:
                    return False
                if read.read(1) == 0:
                    for _ in range(count + 1):
                        out.literal(atoms.byte())
                else:
                    idx2 = read.read(3)
                    if idx2 == 7:
                        return False
                    dist = ladder[idx2][0] + read.read(ladder[idx2][1])
                    size = read.read(4) + (count << 4) + 3
                    if dist > len(out.data):
                        return False
                    out.lookup(dist, size)
        if out.failed:
            return False
    return True


def _lzss3(read, atoms, out):
    ladder = _decode_ladder(read, 3)
    while not out.done():
        if read.read(1) == 0:
            for _ in range(2):
                out.literal(atoms.byte())
        else:
            idx = read.read(2)
            if idx < 3:
                dist = ladder[idx][0] + read.read(ladder[idx][1])
                size = 2 + read.read(3)
                if dist * 2 > len(out.data):
                    return False
                out.lookup(dist * 2, size * 2)
            else:
                count = _read_vli(read, 3)
                if count is None:
                    return False
                if read.read(1) == 0:
                    for _ in range(count + 1):
                        for _k in range(2):
                            out.literal(atoms.byte())
                else:
                    idx2 = read.read(2)
                    if idx2 == 3:
                        return False
                    dist = ladder[idx2][0] + read.read(ladder[idx2][1])
                    size = read.read(3) + (count << 3) + 2
                    if dist * 2 > len(out.data):
                        return False
                    out.lookup(dist * 2, size * 2)
        if out.failed:
            return False
    return True


def _lzss4(read, atoms, out):
    while not out.done():
        out.literal(atoms.byte())
    return True


def popuri_unpack(rom, addr):
    """解压 ROM 中 addr（ROM 地址）处的 popuri 流，返回 (bytes, info)。

    info 里带 lzss/atom/diff 变体和消耗的压缩字节数。
    """
    if addr < ROM_BASE or addr + 4 > ROM_BASE + len(rom):
        raise ValueError("offset out of range: 0x%08X" % addr)
    off = addr - ROM_BASE
    head = struct.unpack_from("<I", rom, off)[0]
    if (head & 0xFF) != 0x70 or (head >> 8) > 0x40000:
        raise ValueError("invalid popuri header 0x%08X" % head)
    expected = head >> 8
    read = _BitReader(rom, off + 4)

    spec = read.read(8)
    lzss, atom, diff = spec & 7, (spec >> 3) & 3, (spec >> 5) & 7
    if atom > 2 or lzss > 4 or diff > 4:
        raise ValueError("invalid popuri format %02X" % spec)

    atoms = _RawAtoms(read)
    if atom == 1:
        atoms = _Huff4Atoms(read)
        if not atoms.ok:
            raise ValueError("bad Huffman tree")
    elif atom == 2:
        atoms = _Huff8Atoms(read)
        if not atoms.ok:
            raise ValueError("bad Huffman tree")

    out = _Out(expected)
    if not (_lzss0, _lzss1, _lzss2, _lzss3, _lzss4)[lzss](read, atoms, out):
        raise ValueError("bad LZSS stream (lzss%d atom%d diff%d, %d/%d)"
                         % (lzss, atom, diff, len(out.data), expected))
    if len(out.data) != expected:
        raise ValueError("size mismatch %d != %d" % (len(out.data), expected))

    data = bytearray(out.data)
    # 差分还原（与 C++ diff0..diff4 相同）
    if diff == 1:                              # 半字节累加
        acc = 0
        for i in range(len(data)):
            b = data[i]
            hi = (b >> 4) & 0xF
            lo = b & 0xF
            acc = (hi + acc) & 0xF
            hi = acc
            acc = (lo + acc) & 0xF
            lo = acc
            data[i] = lo | (hi << 4)
    elif diff == 2:                            # 字节累加
        acc = 0
        for i in range(len(data)):
            acc = (data[i] + acc) & 0xFF
            data[i] = acc
    elif diff == 3:                            # u16 累加
        acc = 0
        for i in range(0, len(data) - 1, 2):
            v = (data[i] | (data[i + 1] << 8))
            v = (v + acc) & 0xFFFF
            acc = v
            data[i] = v & 0xFF
            data[i + 1] = (v >> 8) & 0xFF
    elif diff == 4:                            # 奇偶字节分别累加
        even = odd = 0
        for i in range(0, len(data) - 1, 2):
            even = (data[i] + even) & 0xFF
            odd = (data[i + 1] + odd) & 0xFF
            data[i] = even
            data[i + 1] = odd
    return bytes(data), {"lzss": lzss, "atom": atom, "diff": diff,
                         "packed": 4 + read.consumed(), "size": expected}


# ═══════════════════════════════════════════════════════════════════════
# PNG 写出（RGB8，zlib；不依赖 PIL）
# ═══════════════════════════════════════════════════════════════════════
def write_png(path, rgb):
    """把 (H, W, 3) uint8 数组写成 RGB PNG。"""
    rgb = np.ascontiguousarray(rgb, dtype=np.uint8)
    height, width = rgb.shape[:2]
    raw = bytearray()
    row_bytes = width * 3
    flat = rgb.reshape(height, row_bytes)
    for y in range(height):
        raw.append(0)                          # 每行过滤器 = 0 (None)
        raw.extend(flat[y].tobytes())

    def chunk(tag, data):
        return (struct.pack(">I", len(data)) + tag + data
                + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF))

    with open(path, "wb") as f:
        f.write(b"\x89PNG\r\n\x1a\n")
        f.write(chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0)))
        f.write(chunk(b"IDAT", zlib.compress(bytes(raw), 6)))
        f.write(chunk(b"IEND", b""))


# ═══════════════════════════════════════════════════════════════════════
# 地图表与渲染
# ═══════════════════════════════════════════════════════════════════════
def read_map_table(rom):
    """读 gMapTable，返回每个地图的指针/尺寸。不合法/为空的块指针记为 0。"""
    maps = []
    for i in range(MAP_COUNT):
        off = MAP_TABLE - ROM_BASE + i * MAP_SIZE
        tiles, pal, pal2, l1, l2, l3, terrain, tmap = \
            struct.unpack_from("<8I", rom, off)
        width, height = struct.unpack_from("<HH", rom, off + 0x20)
        indoor = rom[off + 0x24]
        maps.append({
            "index": i, "tiles": tiles, "palette": pal, "palette2": pal2,
            "layer1": l1, "layer2": l2, "layer3": l3,
            "terrain": terrain, "terrainMap": tmap,
            "width": width, "height": height, "indoor": indoor,
        })
    return maps


def _decompress_block(rom, addr, expected):
    if not addr or not (ROM_BASE <= addr < ROM_BASE + len(rom)):
        return None
    data, _info = popuri_unpack(rom, addr)
    if expected is not None and len(data) != expected:
        raise ValueError("block 0x%08X size %d != %d" % (addr, len(data), expected))
    return data


def decode_tiles(tiles_bytes):
    """0x8000 字节 tiles → (ntiles, 8, 8) 的 0..15 像素索引数组。"""
    raw = np.frombuffer(tiles_bytes, dtype=np.uint8)
    raw = raw[: (len(raw) // 32) * 32].reshape(-1, 8, 4).astype(np.uint8)
    nib = np.zeros((raw.shape[0], 8, 8), dtype=np.uint8)
    nib[:, :, 0::2] = raw & 0xF                 # 低 nibble 在左
    nib[:, :, 1::2] = raw >> 4
    return nib


def decode_palettes(pal_bytes):
    """0x1E0 字节 → (15, 16, 3) RGB888（GBA RGB555 每通道 <<3）。"""
    pal = np.frombuffer(pal_bytes, dtype="<u2")
    pal = pal[: (len(pal) // 16) * 16].reshape(-1, 16)
    rgb = np.stack([(pal & 0x1F), ((pal >> 5) & 0x1F), ((pal >> 10) & 0x1F)], -1)
    return (rgb.astype(np.uint16) << 3).astype(np.uint8)


def render_layers(tiles_nib, pal_rgb, layers, width, height):
    """把若干图层（u16 screen entry 字节串）叠成 (h*8, w*8, 3) RGB 图。

    layer1 在最底下全画；layer2/3 的像素索引 0 视为透明（与 render.cpp 相同）。
    """
    img = np.zeros((height * 8, width * 8, 3), dtype=np.uint8)
    for li, layer in enumerate(layers):
        if layer is None:
            continue
        v = np.frombuffer(layer, dtype="<u2")
        v = v[: width * height].reshape(height, width)
        valid = v != EMPTY_TILE
        idx = (v & 0x3FF).astype(np.int32)      # tile 索引
        grp = ((v >> 12) & 0xF).astype(np.int32)  # 调色板组
        # 组 0 只出现在空项；若真的遇到就回退到组 1
        grp = np.clip(np.where(grp == 0, 1, grp), 1, len(pal_rgb))
        px = tiles_nib[idx]                     # (h, w, 8, 8)
        flip_h = ((v >> 10) & 1).astype(bool)
        flip_v = ((v >> 11) & 1).astype(bool)
        px = np.where(flip_h[:, :, None, None], px[:, :, :, ::-1], px)
        px = np.where(flip_v[:, :, None, None], px[:, :, ::-1, :], px)
        # 每个像素按 组/索引 查色
        rgb = pal_rgb.reshape(-1, 3)[((grp - 1) * 16)[:, :, None, None] + px]
        # (h, w, 8, 8, 3) → (h*8, w*8, 3)：把行内像素/y 放到正确位置
        rgb = rgb.transpose(0, 2, 1, 3, 4).reshape(height * 8, width * 8, 3)
        mask = np.repeat(np.repeat(valid, 8, axis=0), 8, axis=1)
        if li > 0:
            # layer2/3：按像素判断，nibble==0 透明
            mask &= (px != 0).transpose(0, 2, 1, 3).reshape(height * 8, width * 8)
        img[mask] = rgb[mask]
    return img


def render_tilesheet(tiles_nib, pal_rgb):
    """tileset 预览：1024 个 tile 排成 32×32，用调色板组 1 上色。"""
    n = tiles_nib.shape[0]
    cols = 32
    rows = (n + cols - 1) // cols
    sheet = np.zeros((rows * 8, cols * 8, 3), dtype=np.uint8)
    pal = pal_rgb[0]                            # 第 1 组调色板
    for i in range(n):
        ty, tx = divmod(i, cols)
        sheet[ty * 8:(ty + 1) * 8, tx * 8:(tx + 1) * 8] = pal[tiles_nib[i]]
    return sheet


def main(argv=None):
    ap = argparse.ArgumentParser(
        description="从 HMCN ROM 提取地图图块（tiles）与地图（图层/合成 PNG）。",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="示例：\n"
               "  python extract_maps.py\n"
               "  python extract_maps.py HMCN.gba maps\n"
               "  python extract_maps.py --rom HMCN.gba --out maps --maps 0-65 --layers --raw")
    ap.add_argument("rom_pos", nargs="?", help="HMCN.gba（同 --rom）")
    ap.add_argument("out_pos", nargs="?", help="输出目录（同 --out）")
    ap.add_argument("--rom", default=None, help="HMCN.gba 路径")
    ap.add_argument("--out", default="maps", help="输出目录（默认 ./maps）")
    ap.add_argument("--maps", default=None, help='只导出这些地图，如 "0-65"')
    ap.add_argument("--layers", action="store_true", help="额外导出每层 PNG")
    ap.add_argument("--raw", action="store_true", help="额外导出解压后的 .bin 原始块")
    args = ap.parse_args(argv)

    rom_path = args.rom or args.rom_pos or find_rom(None)
    if not os.path.isfile(rom_path):
        ap.error("找不到 HMCN.gba，请用 --rom 指定")
    outdir = args.out_pos or args.out
    os.makedirs(outdir, exist_ok=True)
    with open(rom_path, "rb") as f:
        rom = f.read()

    indices = parse_range(args.maps) if args.maps else list(range(MAP_COUNT))
    meta = []
    errors = 0
    for i in indices:
        if not (0 <= i < MAP_COUNT):
            continue
        m = read_map_table(rom)[i]
        w, h = m["width"], m["height"]
        meta.append({
            "index": i, "width": w, "height": h, "indoor": m["indoor"],
            "tiles": "0x%08X" % m["tiles"],
            "palette": "0x%08X" % m["palette"],
            "palette2": "0x%08X" % m["palette2"],
            "layer1": "0x%08X" % m["layer1"],
            "layer2": "0x%08X" % m["layer2"],
            "layer3": "0x%08X" % m["layer3"],
            "terrain": "0x%08X" % m["terrain"],
            "terrainMap": "0x%08X" % m["terrainMap"],
        })
        try:
            tiles = _decompress_block(rom, m["tiles"], TILES_SIZE)
            pal = _decompress_block(rom, m["palette"], PALETTE_SIZE)
            pal2 = _decompress_block(rom, m["palette2"], PALETTE_SIZE)
            layer_bytes = []
            for key in ("layer1", "layer2", "layer3"):
                addr = m[key]
                if not addr:
                    layer_bytes.append(None)
                else:
                    layer_bytes.append(_decompress_block(rom, addr, w * h * 2))
            if tiles is None or pal is None:
                raise ValueError("tiles/palette block missing")
        except Exception as exc:                # noqa: BLE001
            print("map %2d: ERROR %s" % (i, exc), file=sys.stderr)
            errors += 1
            continue

        tiles_nib = decode_tiles(tiles)
        pal_rgb = decode_palettes(pal)
        image = render_layers(tiles_nib, pal_rgb, layer_bytes, w, h)
        write_png(os.path.join(outdir, "map%02d.png" % i), image)
        write_png(os.path.join(outdir, "map%02d_tiles.png" % i),
                  render_tilesheet(tiles_nib, pal_rgb))

        if args.layers:
            for li in range(3):
                if layer_bytes[li] is None:
                    continue
                limg = render_layers(tiles_nib, pal_rgb,
                                     [layer_bytes[li]], w, h)
                write_png(os.path.join(outdir, "map%02d_layer%d.png" % (i, li + 1)),
                          limg)
        if args.raw:
            with open(os.path.join(outdir, "map%02d_tiles.bin" % i), "wb") as f:
                f.write(tiles)
            with open(os.path.join(outdir, "map%02d_pal.bin" % i), "wb") as f:
                f.write(pal)
            if pal2 is not None:
                with open(os.path.join(outdir, "map%02d_pal2.bin" % i), "wb") as f:
                    f.write(pal2)
            for li in range(3):
                if layer_bytes[li] is not None:
                    with open(os.path.join(outdir, "map%02d_layer%d.bin" % (i, li + 1)),
                              "wb") as f:
                        f.write(layer_bytes[li])

    with open(os.path.join(outdir, "maps.json"), "w", encoding="utf-8") as f:
        json.dump(meta, f, ensure_ascii=False, indent=1)
    print("exported %d maps -> %s (errors=%d)" % (len(meta), outdir, errors))
    return 1 if errors else 0


if __name__ == "__main__":
    raise SystemExit(main())
