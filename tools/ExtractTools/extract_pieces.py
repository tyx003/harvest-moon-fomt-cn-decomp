#!/usr/bin/env python3
"""extract_pieces.py -- 从 HMCN ROM 提取地图零件表 gPieceTable。

结构与判定逻辑与 map_editor/src/pieces.cpp 一致：

  零件表紧跟在 gMapTable 之后：gMapTable (66 × 0x28) 的结束地址 = 0x08106474。
  每项 0x18 字节：

      +00 u32 size      低 8 位 = 宽（格），次 8 位 = 高（格）
      +04 u32 block[0]  三个图块块的指针（未压缩的 u16 网格，宽×高 个 u16）
      +08 u32 block[1]  指针为 0 表示没有这一层
      +0C u32 block[2]
      +10 u32 mask[0]   遮罩（未压缩，宽×高 个 u8）
      +14 u32 mask[1]

  共 82 项（宽高上限 64）；记录到第一个非法 size 或"无块且无遮罩"为止。

  图块块内容：宽×高 个 u16（GBA screen entry 风格：bits0-9 tile，bit10/11 翻转，
  bits12-15 调色板组），指向素材 tileset（由地图/房间上下文决定，不在本记录里）。
  遮罩：宽×高 个 u8，0/1/2/3 等（见编辑器 --piece-mask 的颜色含义）。

用法：
  python extract_pieces.py                         # 自动找 HMCN.gba → ./pieces
  python extract_pieces.py HMCN.gba pieces

输出（<out>/）：
  pieces.json   82 项：宽高/地址/块指针/块内容/遮罩指针/遮罩内容
  pieces.txt    可读摘要

依赖：仅标准库。
"""

from __future__ import annotations

import argparse
import json
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROM_BASE = 0x08000000

MAP_TABLE = 0x08105A24
MAP_COUNT = 66
MAP_SIZE = 0x28
PIECE_TABLE = MAP_TABLE + MAP_COUNT * MAP_SIZE     # 0x08106474
PIECE_SIZE = 0x18
PIECE_LIMIT = 256                # 与 C++ locatePieces 的上限一致
MAX_DIM = 64


def find_rom(arg):
    if arg:
        return arg
    for cand in (os.environ.get("HMCN_ROM"),
                 os.path.join(os.getcwd(), "HMCN.gba"),
                 os.path.abspath(os.path.join(HERE, "..", "..", "HMCN.gba"))):
        if cand and os.path.isfile(cand):
            return cand
    return "HMCN.gba"


def _u32(rom, addr):
    return struct.unpack_from("<I", rom, addr - ROM_BASE)[0]


def _in_rom(rom, addr, size=1):
    return ROM_BASE <= addr and addr + size <= ROM_BASE + len(rom)


def locate_pieces(rom):
    """返回零件记录列表（与 C++ locatePieces 相同的停止条件）。"""
    entries = []
    for index in range(PIECE_LIMIT):
        at = PIECE_TABLE + index * PIECE_SIZE
        if not _in_rom(rom, at, PIECE_SIZE):
            break
        size = _u32(rom, at)
        width = size & 0xFF
        height = (size >> 8) & 0xFF
        if width == 0 or height == 0 or width > MAX_DIM or height > MAX_DIM:
            break
        tiles = width * height
        blocks = []
        for slot in range(3):
            pointer = _u32(rom, at + 4 + slot * 4)
            if pointer == 0:
                continue
            if not _in_rom(rom, pointer, tiles * 2):
                blocks = []
                break
            blocks.append(pointer)
        mask0 = _u32(rom, at + 0x10)
        mask1 = _u32(rom, at + 0x14)
        if not blocks and mask0 == 0 and mask1 == 0:
            break
        entries.append({"index": index, "address": at, "width": width,
                        "height": height, "blocks": blocks,
                        "masks": [mask0, mask1]})
    return entries


def read_block(rom, entry, address):
    """读一个 u16 网格块。"""
    if not address or not _in_rom(rom, address, entry["width"] * entry["height"] * 2):
        return None
    n = entry["width"] * entry["height"]
    return list(struct.unpack_from("<%dH" % n, rom, address - ROM_BASE))


def read_mask(rom, entry, address):
    """读一个 u8 遮罩。"""
    if not address or not _in_rom(rom, address, entry["width"] * entry["height"]):
        return None
    n = entry["width"] * entry["height"]
    return list(rom[address - ROM_BASE:address - ROM_BASE + n])


def main(argv=None):
    ap = argparse.ArgumentParser(
        description="从 HMCN ROM 提取地图零件表 gPieceTable（82 项）。",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="示例：\n"
               "  python extract_pieces.py\n"
               "  python extract_pieces.py HMCN.gba pieces")
    ap.add_argument("rom_pos", nargs="?", help="HMCN.gba（同 --rom）")
    ap.add_argument("out_pos", nargs="?", help="输出目录（同 --out）")
    ap.add_argument("--rom", default=None, help="HMCN.gba 路径")
    ap.add_argument("--out", default="pieces", help="输出目录（默认 ./pieces）")
    args = ap.parse_args(argv)

    rom_path = args.rom or args.rom_pos or find_rom(None)
    if not os.path.isfile(rom_path):
        ap.error("找不到 HMCN.gba，请用 --rom 指定")
    outdir = args.out_pos or args.out
    os.makedirs(outdir, exist_ok=True)
    with open(rom_path, "rb") as f:
        rom = f.read()

    entries = locate_pieces(rom)
    out = []
    for entry in entries:
        e = {
            "index": entry["index"],
            "address": "0x%08X" % entry["address"],
            "width": entry["width"], "height": entry["height"],
            "blockPointers": ["0x%08X" % p for p in entry["blocks"]],
            "blocks": [read_block(rom, entry, p) for p in entry["blocks"]],
            "maskPointers": ["0x%08X" % m for m in entry["masks"]],
            "masks": [read_mask(rom, entry, m) for m in entry["masks"]],
        }
        out.append(e)

    with open(os.path.join(outdir, "pieces.json"), "w", encoding="utf-8") as f:
        json.dump(out, f, ensure_ascii=False, separators=(",", ":"))
    lines = ["# 地图零件表 gPieceTable @ 0x%08X" % PIECE_TABLE, ""]
    for e, entry in zip(out, entries):
        lines.append("#%2d  %2dx%-2d  %d block(s)  %dx%d px  blocks=%s masks=%s"
                     % (entry["index"], entry["width"], entry["height"],
                        len(entry["blocks"]), entry["width"] * 8,
                        entry["height"] * 8 * max(1, len(entry["blocks"])),
                        ",".join(e["blockPointers"]) or "-",
                        ",".join(e["maskPointers"]) or "-"))
    with open(os.path.join(outdir, "pieces.txt"), "w",
              encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")
    print("pieces: %d entries -> %s" % (len(entries), outdir))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
