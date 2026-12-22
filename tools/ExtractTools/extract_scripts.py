#!/usr/bin/env python3
"""extract_scripts.py -- 从 HMCN（牧场物语：矿石镇的伙伴们 中文版）ROM 提取事件脚本。

数据来源（与反编译/编辑器一致）：

  gScriptTable @ 0x080F8230，1329 项，每项 4 字节 = Script*（0 号为空）
  事件 id = 索引 × 2

  每个 Script 是一个 RIFF 容器：
      "RIFF" + u32 size（包含开头 8 字节的容器总长）
      "SCR "
      "CODE" + u32 len + u32 指令流字节数 + 指令流
      "JUMP" + u32 len + 跳转/选择肢数据
      "STR " + u32 len + 文本块
    块按声明长度紧接，不附加 RIFF 偶数对齐字节。

  指令（CODE，去掉前 4 字节长度字段之后）：
      字节 raw：opcode = raw & 0x7F，bit7 = 相对（条件取反）标记
      操作数长度（与 src/script.cpp opSize 一致）：
          0x13 pushm / 0x14 popm / 0x17 push            → u32
          0x18..0x1E b/blt/ble/beq/bne/bge/bgt          → u32（偏移）
          0x21 call                                     → u32 funcId
          0x22 push16                                   → u16
          0x23 push8                                    → u8
          0x24 select                                   → u32
          其余（0x00..0x24 中未列出的、以及更大的）      → 1 字节
      分支操作数是相对 CODE 指令流起点的偏移。

  文本（STR）：u32 count，u32 count 个偏移，再是数据起点之后的各段文本。
      文本编码：双字节汉字（高低字节映射到字形表 0x0877B76C，7850 项 u16），
      单字节 ASCII、0x0D → "/"、0xFF xx → 控制参数（[player_name] 等）。
      字形编号 → 汉字需要编辑器里 OCR 出来的 src/data_glyphs.inc 映射表；
      该文件不存在时仍能导出字节码/文本结构，但汉字显示为 '?'。

  函数 id 的名字来自 src/data_functions.inc（可选）。

用法：
  python extract_scripts.py                         # 自动找 HMCN.gba → ./scripts
  python extract_scripts.py HMCN.gba scripts
  python extract_scripts.py --rom HMCN.gba --out scripts --ids 1-10 --raw

输出（<out>/）：
  manifest.json       每个脚本的索引/事件 id/地址/各块大小/文本（解码后的 UTF-8）
  all.txt             全部脚本的可读反汇编 + 文本
  scripts.json        （--json）逐条指令 + 原始操作数（给工具用）
  raw/gScriptNNNN.bin （--raw）原始 RIFF 容器；gScriptTable.bin 指针表

依赖：仅标准库（文本解码需要同仓库的 src/data_glyphs.inc 与 src/data_functions.inc，
      没有也能工作，只是汉字和函数名退化）。
"""

from __future__ import annotations

import argparse
import json
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))

# ── ROM 地址与常量 ──────────────────────────────────────────────────────
SCRIPT_TABLE = 0x080F8230
SCRIPT_COUNT = 1329

GLYPH_TABLE_OFFSET = 0x77B76C       # ROM 文件偏移；字形编号 u16 × 7850
GLYPH_COUNT = 7850

GLYPHS_INC = os.path.join(HERE, "..", "src", "data_glyphs.inc")
FUNCS_INC = os.path.join(HERE, "..", "src", "data_functions.inc")

# 操作码名字表（0x00..0x24；与 src/script.cpp opcodeName 相同）
OP_NAMES = [
    "nop", "equ", "addequ", "subequ", "mulequ", "divequ", "modequ", "add",
    "sub", "mul", "div", "mod", "and", "or", "inc", "dec",
    "neg", "not", "cmp", "pushm", "popm", "dup", "pop", "push",
    "b", "blt", "ble", "beq", "bne", "bge", "bgt", "bi",
    "end", "call", "push16", "push8", "select",
]

# 操作数长度（字节）；未列出的指令只有 1 字节
OP_SIZE = {0x13: 5, 0x14: 5, 0x17: 5,
           0x18: 5, 0x19: 5, 0x1A: 5, 0x1B: 5, 0x1C: 5, 0x1D: 5, 0x1E: 5,
           0x21: 5, 0x22: 3, 0x23: 2, 0x24: 5}

# 文本控制码（0xFF xx）的显示名（与 src/script.cpp decodeText 相同）
CTRL_NAMES = {
    0x21: "player_name", 0x22: "horse_name", 0x23: "dog_name",
    0x24: "farm_name", 0x25: "slot25", 0x26: "slot26", 0x27: "slot27",
    0x28: "slot28", 0x29: "nickname", 0x2A: "person_name",
    0x2B: "other_farm_name", 0x2C: "other_farm_owner",
    0x2D: "other_farm_owner2",
}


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


def parse_range(text):
    """解析 "1-10" / "1,3,5-9" 这种范围写法。"""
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


# ═══════════════════════════════════════════════════════════════════════
# 字形/函数名映射（来自编辑器源码目录下的生成文件，可选）
# ═══════════════════════════════════════════════════════════════════════
def load_glyph_texts():
    """读 src/data_glyphs.inc：字形编号 → UTF-8 文本。"""
    glyphs = {}
    try:
        text = open(GLYPHS_INC, encoding="utf-8").read()
    except OSError:
        return glyphs
    for m in re.finditer(r'\{(\d+),\s*"(.*?)"\},', text):
        glyphs[int(m.group(1))] = m.group(2)
    return glyphs


def load_func_names():
    """读 src/data_functions.inc：函数 id → 名字。"""
    names = {}
    try:
        text = open(FUNCS_INC, encoding="utf-8").read()
    except OSError:
        return names
    for m in re.finditer(
            r'\{0x([0-9A-Fa-f]+),\s*"([^"]*)",\s*(\d+)\}', text):
        names[int(m.group(1), 16)] = m.group(2)
    return names


class TextDecoder:
    """把 STR 段里的文本字节解成 UTF-8（与 src/script.cpp decodeText 同规则）。"""

    def __init__(self, rom):
        self.rom = rom
        self.glyphs = load_glyph_texts()
        self.table = struct.unpack_from("<%dH" % GLYPH_COUNT, rom,
                                        GLYPH_TABLE_OFFSET)

    def decode(self, data):
        out = []
        i = 0
        while i < len(data):
            byte = data[i]
            if byte == 0x05 and i + 1 < len(data) and data[i + 1] == 0:
                break                                   # 文本结束
            if byte == 0x0D:
                out.append("/")
                i += 1
                continue
            if byte == 0x0A:
                i += 1
                continue
            if byte == 0xFF and i + 1 < len(data):
                code = data[i + 1]
                name = CTRL_NAMES.get(code)
                out.append("[%s]" % name if name else "[ctrl %02X]" % code)
                i += 2
                continue
            if byte < 0x81:
                if 32 <= byte < 127:
                    out.append(chr(byte))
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
            if 0 <= key < GLYPH_COUNT and GLYPH_COUNT and self.table:
                glyph = self.table[key]
                out.append("?" if glyph == 0xFFFF
                           else self.glyphs.get(glyph, "?"))
            else:
                out.append("?")
            i += 2
        return "".join(out)


# ═══════════════════════════════════════════════════════════════════════
# 容器与指令
# ═══════════════════════════════════════════════════════════════════════
def read_script_container(rom, address):
    """读一个 RIFF/SCR 容器，返回 {'code','jump','str','size'} 或 None。"""
    if address < 0x08000000 or address + 12 > 0x08000000 + len(rom):
        return None
    off = address - 0x08000000
    if rom[off:off + 4] != b"RIFF" or rom[off + 8:off + 12] != b"SCR ":
        return None
    size = struct.unpack_from("<I", rom, off + 4)[0]
    end = off + size
    if size < 12 or end > len(rom):
        return None
    chunks = {"code": b"", "jump": b"", "str": b"", "size": size}
    pos = off + 12
    while pos < end:
        if end - pos < 8:
            return None
        tag = rom[pos:pos + 4]
        length = struct.unpack_from("<I", rom, pos + 4)[0]
        data = pos + 8
        if data + length > end:
            return None
        if tag == b"CODE":
            if pos != off + 12 or length < 4 or struct.unpack_from("<I", rom, data)[0] != length - 4:
                return None
            chunks["code"] = rom[data:data + length]
        elif tag == b"JUMP":
            chunks["jump"] = rom[data:data + length]
        elif tag == b"STR ":
            if length < 4:
                return None
            count = struct.unpack_from("<I", rom, data)[0]
            pool_size = length - 4 - count * 4
            if pool_size < 0:
                return None
            offsets = struct.iter_unpack("<I", rom[data + 4:data + 4 + count * 4])
            if any(offset >= pool_size for (offset,) in offsets):
                return None
            chunks["str"] = rom[data:data + length]
        pos = data + length
    return chunks if chunks["code"] else None


def disassemble(code, func_names=None):
    """CODE 指令流（已去掉 4 字节长度字段）→ 指令列表。"""
    insns = []
    pos = 0
    while pos < len(code):
        raw = code[pos]
        opcode = raw & 0x7F
        size = OP_SIZE.get(opcode, 1)
        if pos + size > len(code):
            break
        operands = code[pos + 1:pos + size]
        insn = {"off": pos, "opcode": opcode, "raw": raw, "size": size,
                "name": OP_NAMES[opcode] if opcode < len(OP_NAMES) else
                        "op%02X" % opcode, "operand": None}
        if opcode in (0x13, 0x14, 0x17, 0x21, 0x24) or 0x18 <= opcode <= 0x1E:
            insn["operand"] = struct.unpack_from("<I", operands, 0)[0]
        elif opcode == 0x22:
            insn["operand"] = struct.unpack_from("<H", operands, 0)[0]
        elif opcode == 0x23:
            insn["operand"] = operands[0]
        if opcode == 0x21 and func_names:
            insn["func_name"] = func_names.get(insn["operand"])
        insns.append(insn)
        pos += size
    return insns


def parse_strings(raw, decoder):
    """STR 块 → 解码后的文本列表。"""
    if len(raw) < 4:
        return []
    count = struct.unpack_from("<I", raw, 0)[0]
    if count == 0 or count >= 4096 or 4 + count * 4 > len(raw):
        return []
    base = 4 + count * 4
    offsets = [struct.unpack_from("<I", raw, 4 + i * 4)[0] for i in range(count)]
    texts = []
    for i in range(count):
        start = base + offsets[i]
        stop = base + offsets[i + 1] if i + 1 < count else len(raw)
        if start > len(raw) or stop > len(raw) or stop < start:
            texts.append("")
            continue
        texts.append(decoder.decode(raw[start:stop]))
    return texts


# ═══════════════════════════════════════════════════════════════════════
# 导出
# ═══════════════════════════════════════════════════════════════════════
def format_insn(insn, code_start_addr):
    """一条指令 → 文本行。"""
    off = insn["off"]
    raw = insn["raw"]
    name = insn["name"]
    operand = insn["operand"]
    flag = "!" if (raw & 0x80) else ""
    text = "  %04X  %-2s %-8s" % (off, "%02X" % raw, name + flag)
    if operand is None:
        return text
    if insn["opcode"] == 0x21:
        fname = insn.get("func_name")
        return text + "call 0x%03X%s" % (operand,
                                         " (%s)" % fname if fname else "")
    if 0x18 <= insn["opcode"] <= 0x1E:
        return text + "-> 0x%04X (addr 0x%08X)" % (
            operand, code_start_addr + operand)
    if insn["opcode"] == 0x23:
        return text + "%d" % operand
    if insn["opcode"] == 0x22:
        return text + "%d" % operand
    return text + "0x%X" % operand


def export_script(rom, index, decoder, func_names):
    """解析并渲染一个脚本，返回 (meta, text_block, instructions)。"""
    ptr = struct.unpack_from("<I", rom, SCRIPT_TABLE - 0x08000000 + index * 4)[0]
    if ptr == 0:
        return None
    chunks = read_script_container(rom, ptr)
    if chunks is None:
        return {"index": index, "eventId": index * 2,
                "address": "0x%08X" % ptr, "error": "invalid RIFF/SCR container"}, "", []
    code = chunks["code"]
    code_body = code[4:] if len(code) >= 4 else b""
    code_start_addr = ptr + 12 + 8 + 4               # HMCN 的首块是 CODE
    strings = parse_strings(chunks["str"], decoder)
    insns = disassemble(code_body, func_names)
    meta = {
        "index": index, "eventId": index * 2,
        "address": "0x%08X" % ptr,
        "riff_size": chunks["size"],
        "code_size": len(code), "jump_size": len(chunks["jump"]),
        "str_size": len(chunks["str"]),
        "instructions": len(insns), "strings": strings,
    }
    lines = []
    lines.append("=" * 78)
    lines.append("脚本 #%d  事件 0x%04X  地址 0x%08X  CODE %d 字节  "
                 "JUMP %d  STR %d" % (index, index * 2, ptr, len(code),
                                      len(chunks["jump"]), len(chunks["str"])))
    lines.append("=" * 78)
    if strings:
        lines.append("[文本]")
        for i, s in enumerate(strings):
            lines.append("  [%d] %s" % (i, s))
    lines.append("[字节码]")
    for insn in insns:
        lines.append(format_insn(insn, code_start_addr))
    return meta, "\n".join(lines), insns


def main(argv=None):
    ap = argparse.ArgumentParser(
        description="从 HMCN ROM 提取事件脚本（RIFF 容器 + 反汇编 + 文本）。",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="示例：\n"
               "  python extract_scripts.py\n"
               "  python extract_scripts.py HMCN.gba scripts\n"
               "  python extract_scripts.py --rom HMCN.gba --out scripts --ids 1-10 --raw")
    ap.add_argument("rom_pos", nargs="?", help="HMCN.gba（同 --rom）")
    ap.add_argument("out_pos", nargs="?", help="输出目录（同 --out）")
    ap.add_argument("--rom", default=None, help="HMCN.gba 路径")
    ap.add_argument("--out", default="scripts", help="输出目录（默认 ./scripts）")
    ap.add_argument("--ids", default=None, help='只导出这些脚本索引，如 "1-10"')
    ap.add_argument("--raw", action="store_true", help="额外写原始 RIFF 容器 .bin")
    ap.add_argument("--json", action="store_true",
                    help="额外写 scripts.json（逐条指令）")
    args = ap.parse_args(argv)

    rom_path = args.rom or args.rom_pos or find_rom(None)
    if not os.path.isfile(rom_path):
        ap.error("找不到 HMCN.gba，请用 --rom 指定")
    outdir = args.out_pos or args.out
    os.makedirs(outdir, exist_ok=True)
    with open(rom_path, "rb") as f:
        rom = f.read()

    decoder = TextDecoder(rom)
    func_names = load_func_names()
    wanted = parse_range(args.ids) if args.ids else list(range(1, SCRIPT_COUNT))

    manifest = []
    all_lines = []
    json_scripts = []
    raw_dir = os.path.join(outdir, "raw")
    if args.raw:
        os.makedirs(raw_dir, exist_ok=True)
        with open(os.path.join(raw_dir, "gScriptTable.bin"), "wb") as f:
            f.write(rom[SCRIPT_TABLE - 0x08000000:
                        SCRIPT_TABLE - 0x08000000 + SCRIPT_COUNT * 4])

    for index in wanted:
        if not (0 <= index < SCRIPT_COUNT):
            continue
        result = export_script(rom, index, decoder, func_names)
        if result is None:
            continue
        meta, block, insns = result
        manifest.append(meta)
        if block:
            all_lines.append(block)
            all_lines.append("")
        if args.json:
            json_scripts.append({"index": index, "eventId": index * 2,
                                 "address": meta["address"],
                                 "instructions": insns,
                                 "strings": meta.get("strings", [])})
        if args.raw and "error" not in meta:
            off = int(meta["address"], 16) - 0x08000000
            with open(os.path.join(raw_dir, "gScript%04d.bin" % index),
                      "wb") as f:
                f.write(rom[off:off + meta["riff_size"]])

    with open(os.path.join(outdir, "manifest.json"), "w", encoding="utf-8") as f:
        json.dump(manifest, f, ensure_ascii=False, indent=1)
    with open(os.path.join(outdir, "all.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(all_lines))
    if args.json:
        with open(os.path.join(outdir, "scripts.json"), "w",
                  encoding="utf-8") as f:
            json.dump(json_scripts, f, ensure_ascii=False, separators=(",", ":"))
    print("exported %d scripts -> %s" % (len(manifest), outdir))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
