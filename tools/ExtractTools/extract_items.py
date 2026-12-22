#!/usr/bin/env python3
"""extract_items.py -- 从 HMCN ROM 提取物品表（工具/食物/文章/产品）与名称、描述文本。

四张表（结构来自反编译的 item_info 头文件与 .def 定义）：

  gToolInfo    0x080E9EEC   81 项 × 12 字节
      +00 char* name   +04 u16 icon_id   +06 pad   +08 char* desc
  gFoodInfo    0x080ED3D8  171 项 × 16 字节
      +00 char* name   +04 u8 is_drink   +05 i8 stamina   +06 i8 fatigue
      +07 pad          +08 u16 icon_id   +0A pad           +0C char* desc
  gArticleInfo 0x080EF738   95 项 × 12 字节
      +00 char* name   +04 u16 icon_id   +06 pad   +08 char* desc
  gProductInfo 0x080EFBAC  103 项 ×  4 字节
      u32: bits 0-14 price，bit 15 kind（0=food，1=article），bits 16-23 item

文本编码：与脚本文本同一套"双字节码 → 字形表 0x0877B76C（7850 项 u16）→
src/data_glyphs.inc 的 OCR 映射"；单字节 ASCII 原样，0x05 xx 为控制码（跳过），
0x0D/0x0A 为换行，0x00 或 0x05 0x00 结束。

用法：
  python extract_items.py                          # 自动找 HMCN.gba → ./items
  python extract_items.py HMCN.gba items

输出（<out>/）：
  items.json   四张表的全部条目（名字/描述已解码为 UTF-8）
  items.txt    可读清单

依赖：仅标准库；汉字需要同仓库的 src/data_glyphs.inc（没有也能导出数字字段，
      汉字显示为 ?）。
"""

from __future__ import annotations

import argparse
import json
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROM_BASE = 0x08000000

GLYPH_TABLE_OFFSET = 0x77B76C
GLYPH_COUNT = 7850

# (json 键, 符号名, 基址, 条目数, 条目大小, 类型)
TABLES = [
    ("tools", "gToolInfo", 0x080E9EEC, 81, 12, "tool"),
    ("foods", "gFoodInfo", 0x080ED3D8, 171, 16, "food"),
    ("articles", "gArticleInfo", 0x080EF738, 95, 12, "article"),
    ("products", "gProductInfo", 0x080EFBAC, 103, 4, "product"),
]

GLYPHS_INC = os.path.join(HERE, "..", "src", "data_glyphs.inc")


def find_rom(arg):
    if arg:
        return arg
    for cand in (os.environ.get("HMCN_ROM"),
                 os.path.join(os.getcwd(), "HMCN.gba"),
                 os.path.abspath(os.path.join(HERE, "..", "..", "HMCN.gba"))):
        if cand and os.path.isfile(cand):
            return cand
    return "HMCN.gba"


def load_glyphs():
    """读 src/data_glyphs.inc：字形编号 → UTF-8 文本。"""
    glyphs = {}
    try:
        text = open(GLYPHS_INC, encoding="utf-8").read()
    except OSError:
        return glyphs
    for m in re.finditer(r'\{(\d+),\s*"(.*?)"\},', text):
        glyphs[int(m.group(1))] = m.group(2)
    return glyphs


def read_cn_string(rom, address, maxlen=2048):
    """按引擎规则读一个 C 字符串的原始字节（到 0x00 / 0x05 0x00 为止）。"""
    if not (ROM_BASE <= address < ROM_BASE + len(rom)):
        return b""
    off = address - ROM_BASE
    out = bytearray()
    i = off
    while i - off < maxlen and i < len(rom):
        b = rom[i]
        if b == 0:
            break
        if b == 0x05:
            nxt = rom[i + 1] if i + 1 < len(rom) else 0
            if nxt == 0:
                break
            out += rom[i:i + 2]
            i += 2
            continue
        if 0x81 <= b <= 0x9F or 0xE0 <= b <= 0xEA:
            out += rom[i:i + 2]
            i += 2
            continue
        out.append(b)
        i += 1
    return bytes(out)


class ItemText:
    """物品字符串的解码（0x05 xx 控制码、0x0D/0x0A 换行、双字节字形）。"""

    def __init__(self, rom):
        self.glyphs = load_glyphs()
        self.table = struct.unpack_from("<%dH" % GLYPH_COUNT, rom, GLYPH_TABLE_OFFSET)

    def decode(self, data):
        out = []
        i = 0
        while i < len(data):
            b = data[i]
            if b == 0x05:
                i += 2                          # 控制码，跳过
                continue
            if b == 0x0D:
                out.append("\n")
                i += 1
                if i < len(data) and data[i] == 0x0A:
                    i += 1
                continue
            if b == 0x0A:
                out.append("\n")
                i += 1
                continue
            if b < 0x81:
                out.append(chr(b))
                i += 1
                continue
            if i + 1 >= len(data):
                break
            hi, lo = data[i], data[i + 1]
            if 0x81 <= hi <= 0x9F:
                key = (hi - 0x81) * 189 + (lo - 0x40)
            elif 0xE0 <= hi <= 0xEA:
                key = (hi - 0xC1) * 189 + (lo - 0x40)
            else:
                key = -1
            if 0 <= key < GLYPH_COUNT:
                glyph = self.table[key]
                out.append("?" if glyph == 0xFFFF
                           else self.glyphs.get(glyph, "?"))
            else:
                out.append("?")
            i += 2
        return "".join(out)


def _cstr(rom, decoder, addr):
    """地址 → 解码后的字符串（顺带返回原始字节）。"""
    raw = read_cn_string(rom, addr) if addr else b""
    return decoder.decode(raw), raw


def read_tool(rom, base, count, decoder):
    out = []
    for i in range(count):
        at = base + i * 12
        name_ptr = struct.unpack_from("<I", rom, at - ROM_BASE)[0]
        icon = struct.unpack_from("<H", rom, at - ROM_BASE + 4)[0]
        desc_ptr = struct.unpack_from("<I", rom, at - ROM_BASE + 8)[0]
        name, _ = _cstr(rom, decoder, name_ptr)
        desc, _ = _cstr(rom, decoder, desc_ptr)
        out.append({"index": i, "name": name, "nameAddress": "0x%08X" % name_ptr,
                    "iconId": icon, "description": desc,
                    "descAddress": "0x%08X" % desc_ptr})
    return out


def read_food(rom, base, count, decoder):
    out = []
    for i in range(count):
        at = base + i * 16 - ROM_BASE
        name_ptr = struct.unpack_from("<I", rom, at)[0]
        flags = rom[at + 4]
        stamina = struct.unpack_from("<b", rom, at + 5)[0]
        fatigue = struct.unpack_from("<b", rom, at + 6)[0]
        icon = struct.unpack_from("<H", rom, at + 8)[0]
        desc_ptr = struct.unpack_from("<I", rom, at + 12)[0]
        name, _ = _cstr(rom, decoder, name_ptr)
        desc, _ = _cstr(rom, decoder, desc_ptr)
        out.append({"index": i, "name": name, "nameAddress": "0x%08X" % name_ptr,
                    "isDrink": flags & 1, "stamina": stamina, "fatigue": fatigue,
                    "iconId": icon, "description": desc,
                    "descAddress": "0x%08X" % desc_ptr})
    return out


def read_article(rom, base, count, decoder):
    out = []
    for i in range(count):
        at = base + i * 12 - ROM_BASE
        name_ptr = struct.unpack_from("<I", rom, at)[0]
        icon = struct.unpack_from("<H", rom, at + 4)[0]
        desc_ptr = struct.unpack_from("<I", rom, at + 8)[0]
        name, _ = _cstr(rom, decoder, name_ptr)
        desc, _ = _cstr(rom, decoder, desc_ptr)
        out.append({"index": i, "name": name, "nameAddress": "0x%08X" % name_ptr,
                    "iconId": icon, "description": desc,
                    "descAddress": "0x%08X" % desc_ptr})
    return out


def read_product(rom, base, count):
    out = []
    for i in range(count):
        v = struct.unpack_from("<I", rom, base + i * 4 - ROM_BASE)[0]
        out.append({"index": i, "price": v & 0x7FFF,
                    "kind": (v >> 15) & 1,
                    "kindName": "food" if not ((v >> 15) & 1) else "article",
                    "item": (v >> 16) & 0xFF})
    return out


def main(argv=None):
    ap = argparse.ArgumentParser(
        description="从 HMCN ROM 提取物品表（gToolInfo/gFoodInfo/gArticleInfo/gProductInfo）。",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="示例：\n"
               "  python extract_items.py\n"
               "  python extract_items.py HMCN.gba items")
    ap.add_argument("rom_pos", nargs="?", help="HMCN.gba（同 --rom）")
    ap.add_argument("out_pos", nargs="?", help="输出目录（同 --out）")
    ap.add_argument("--rom", default=None, help="HMCN.gba 路径")
    ap.add_argument("--out", default="items", help="输出目录（默认 ./items）")
    args = ap.parse_args(argv)

    rom_path = args.rom or args.rom_pos or find_rom(None)
    if not os.path.isfile(rom_path):
        ap.error("找不到 HMCN.gba，请用 --rom 指定")
    outdir = args.out_pos or args.out
    os.makedirs(outdir, exist_ok=True)
    with open(rom_path, "rb") as f:
        rom = f.read()
    decoder = ItemText(rom)

    tables = {}
    readers = {"tool": read_tool, "food": read_food, "article": read_article}
    for key, symbol, base, count, size, kind in TABLES:
        if kind == "product":
            entries = read_product(rom, base, count)
        else:
            entries = readers[kind](rom, base, count, decoder)
        tables[key] = {"symbol": symbol, "address": "0x%08X" % base,
                       "count": count, "entrySize": size, "entries": entries}

    with open(os.path.join(outdir, "items.json"), "w", encoding="utf-8") as f:
        json.dump(tables, f, ensure_ascii=False, indent=1)
    lines = ["# 物品表（HMCN）", ""]
    for key, symbol, base, count, size, kind in TABLES:
        lines.append("%s (%s @ 0x%08X, %d 项)" % (key, symbol, base, count))
        for e in tables[key]["entries"]:
            if kind == "product":
                lines.append("  %3d  price=%-5d kind=%-7s item=%d"
                             % (e["index"], e["price"], e["kindName"], e["item"]))
            elif kind == "food":
                lines.append("  %3d  %s  (drink=%d stamina=%d fatigue=%d icon=%d)"
                             % (e["index"], e["name"], e["isDrink"],
                                e["stamina"], e["fatigue"], e["iconId"]))
                lines.append("       %s" % e["description"].replace("\n", " / "))
            else:
                lines.append("  %3d  %s  (icon=%d)" % (e["index"], e["name"],
                                                       e["iconId"]))
                lines.append("       %s" % e["description"].replace("\n", " / "))
        lines.append("")
    with open(os.path.join(outdir, "items.txt"), "w",
              encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines) + "\n")
    print("items: %s -> %s" % (", ".join("%s=%d" % (k, tables[k]["count"])
                                        for k in tables), outdir))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
