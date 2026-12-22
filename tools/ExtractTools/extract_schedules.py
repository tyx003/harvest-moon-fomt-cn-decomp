#!/usr/bin/env python3
"""extract_schedules.py -- 从 HMCN ROM 提取角色日程（ActorSchedule）。

结构与解析逻辑与反编译/编辑器一致（decomp/include/hmcn/schedule.h、
map_editor/src/schedule.cpp）：

  在 0x080F0000..0x080F3400 之间按 4 字节扫描"组头"（每项 12 字节）：
      +00 u32 function      选变体的函数
      +04 u32 (保留/未知)
      +08 u32 variantArray  变体指针数组
  判定：function 在 0x08000000..0x080D0000 且 variantArray 在 0x080F1200..0x080F4000。

  变体（variantArray 指向）：
      +00 u32 count         条目数 1..64
      +04 u32 entries       指向 ScheduleEntry 数组（0x080F1300..0x080F3400）
      ScheduleEntry: +00 u16 time（06:00 起的分钟数），+04 u32 script（ScheduleScript*）

  日程脚本（ScheduleScript，12 字节头）：
      +00 u32 points        路径点数组
      +04 u16 pointCount    ≤64
      +06 u16 x  +08 u16 y
      +0A u8 flagsA  +0B u8 flagsB
      SchedulePoint（4 字节）：u16 time，u16 coord；coord 是 x 还是 y 取决于其高字节

  时间标签：小时 = (minutes + 360) / 60，分钟 = (minutes + 360) % 60。

用法：
  python extract_schedules.py                      # 自动找 HMCN.gba → ./schedules
  python extract_schedules.py HMCN.gba schedules

输出（<out>/）：
  schedules.txt    与编辑器 `map_editor_cli --schedules` 相同格式的可读文本
  schedules.json   结构化数据（组/变体/条目/路径点）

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

SCAN_BEGIN = 0x080F0000
SCAN_END = 0x080F3400
SCHEDULE_PTR_MIN = 0x080F1200
SCHEDULE_PTR_MAX = 0x080F4000
ENTRIES_MIN = 0x080F1300
ENTRIES_MAX = 0x080F3400
TIME_BASE = 6 * 60                   # 06:00


def find_rom(arg):
    if arg:
        return arg
    for cand in (os.environ.get("HMCN_ROM"),
                 os.path.join(os.getcwd(), "HMCN.gba"),
                 os.path.abspath(os.path.join(HERE, "..", "..", "HMCN.gba"))):
        if cand and os.path.isfile(cand):
            return cand
    return "HMCN.gba"


def _u8(rom, addr):
    return rom[addr - ROM_BASE]


def _u16(rom, addr):
    return struct.unpack_from("<H", rom, addr - ROM_BASE)[0]


def _u32(rom, addr):
    return struct.unpack_from("<I", rom, addr - ROM_BASE)[0]


def _in_rom(rom, addr):
    return ROM_BASE <= addr < ROM_BASE + len(rom)


def is_schedule_pointer(addr):
    return SCHEDULE_PTR_MIN <= addr <= SCHEDULE_PTR_MAX


def is_valid_variant(rom, addr):
    """与 schedule.cpp isValidVariant 相同的检查。"""
    if not is_schedule_pointer(addr) or addr + 8 > ROM_BASE + len(rom):
        return False
    count = _u32(rom, addr)
    entries = _u32(rom, addr + 4)
    if not (1 <= count <= 64):
        return False
    if not (ENTRIES_MIN <= entries <= ENTRIES_MAX):
        return False
    return True


def time_label(minutes):
    total = minutes + TIME_BASE
    return "%02d:%02d" % ((total // 60) % 24, total % 60)


def read_schedule_script(rom, address):
    """读一个 ScheduleScript 头 + 路径点。越界返回 None。"""
    if not _in_rom(rom, address) or address + 12 > ROM_BASE + len(rom):
        return None
    points = _u32(rom, address)
    point_count = _u16(rom, address + 4)
    out = {
        "address": address,
        "pointCount": min(point_count, 64),
        "x": _u16(rom, address + 6),
        "y": _u16(rom, address + 8),
        "flagsA": _u8(rom, address + 10),
        "flagsB": _u8(rom, address + 11),
        "points": [],
    }
    for i in range(out["pointCount"]):
        at = points + i * 4
        if not _in_rom(rom, at) or at + 4 > ROM_BASE + len(rom):
            break
        out["points"].append({
            "time": _u16(rom, at),
            "coord": _u16(rom, at + 2),
            "isY": _u8(rom, at + 3) != 0,
        })
    return out


def parse_schedules(rom):
    """扫描并解析全部日程组（返回 list[dict]，顺序与 C++ 相同）。"""
    groups = []
    for address in range(SCAN_BEGIN, SCAN_END, 4):
        if address + 12 > ROM_BASE + len(rom):
            break
        fn = _u32(rom, address)
        array = _u32(rom, address + 8)
        if not (0x08000000 <= fn <= 0x080D0000):
            continue
        if not is_schedule_pointer(array):
            continue
        # 统计数组里连续有效/空槽的个数（遇到第一个无效变体就停）
        slots = real = 0
        while slots < 32:
            slot_address = array - ROM_BASE + slots * 4
            if slot_address + 4 > len(rom):
                break
            pointer = struct.unpack_from("<I", rom, slot_address)[0]
            if pointer == 0:
                slots += 1
                continue
            if not is_valid_variant(rom, pointer):
                break
            real += 1
            slots += 1
        if real < 1:
            continue

        group = {"header": address, "fn": fn, "array": array, "slotCount": slots,
                 "variants": []}
        for i in range(slots):
            pointer = _u32(rom, array + i * 4)
            variant = {"slot": i, "present": False}
            if pointer != 0 and is_valid_variant(rom, pointer):
                count = min(_u32(rom, pointer), 64)
                entries_ptr = _u32(rom, pointer + 4)
                variant["present"] = True
                variant["address"] = pointer
                entries = []
                for k in range(count):
                    at = entries_ptr + k * 8
                    if not _in_rom(rom, at) or at + 8 > ROM_BASE + len(rom):
                        break
                    time = _u16(rom, at)
                    script = _u32(rom, at + 4)
                    entry = {"time": time, "timeLabel": time_label(time),
                             "script": script}
                    info = read_schedule_script(rom, script)
                    if info is not None:
                        entry.update({"x": info["x"], "y": info["y"],
                                      "pointCount": info["pointCount"],
                                      "points": info["points"]})
                    entries.append(entry)
                variant["entries"] = entries
            group["variants"].append(variant)
        groups.append(group)
    return groups


def render_text(groups):
    """与 C++ renderSchedulesText 逐字节相同的文本。"""
    lines = ["# 角色日程（ActorSchedule）完整导出", "",
             "共 %d 组，每组一个函数指针 + 一个日程指针数组。" % len(groups),
             "时间 = 从早上 6:00 起的分钟数。", ""]
    for g, group in enumerate(groups):
        lines.append("## 组 %d  header=0x%X  fn=0x%X  数组=0x%X  %d 项"
                     % (g, group["header"], group["fn"], group["array"],
                        group["slotCount"]))
        for i, variant in enumerate(group["variants"]):
            if not variant["present"]:
                lines.append("  - 变体 %d: 无" % i)
                continue
            lines.append("  - 变体 %d: 0x%X  %d 条"
                         % (i, variant["address"], len(variant["entries"])))
            for entry in variant["entries"]:
                lines.append("      %s  pos(%d, %d)  script=0x%X  points=%d"
                             % (entry["timeLabel"], entry.get("x", 0),
                                entry.get("y", 0), entry["script"],
                                entry.get("pointCount", 0)))
        lines.append("")
    while lines and lines[-1] == "":
        lines.pop()
    return "\n".join(lines) + "\n"


def main(argv=None):
    ap = argparse.ArgumentParser(
        description="从 HMCN ROM 提取角色日程（ActorSchedule）。",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="示例：\n"
               "  python extract_schedules.py\n"
               "  python extract_schedules.py HMCN.gba schedules")
    ap.add_argument("rom_pos", nargs="?", help="HMCN.gba（同 --rom）")
    ap.add_argument("out_pos", nargs="?", help="输出目录（同 --out）")
    ap.add_argument("--rom", default=None, help="HMCN.gba 路径")
    ap.add_argument("--out", default="schedules", help="输出目录（默认 ./schedules）")
    args = ap.parse_args(argv)

    rom_path = args.rom or args.rom_pos or find_rom(None)
    if not os.path.isfile(rom_path):
        ap.error("找不到 HMCN.gba，请用 --rom 指定")
    outdir = args.out_pos or args.out
    os.makedirs(outdir, exist_ok=True)
    with open(rom_path, "rb") as f:
        rom = f.read()

    groups = parse_schedules(rom)
    nvariants = sum(1 for g in groups for v in g["variants"] if v["present"])
    nentries = sum(len(v.get("entries", []))
                   for g in groups for v in g["variants"])
    with open(os.path.join(outdir, "schedules.txt"), "w",
              encoding="utf-8", newline="\n") as f:
        f.write(render_text(groups))
    with open(os.path.join(outdir, "schedules.json"), "w",
              encoding="utf-8") as f:
        json.dump(groups, f, ensure_ascii=False, indent=1)
    print("schedules: %d groups, %d variants, %d entries -> %s"
          % (len(groups), nvariants, nentries, outdir))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
