#!/usr/bin/env python3
"""extract_schedules.py -- 从 HMCN ROM 提取角色日程（ScheduleSet/Schedule/Route）。

结构与 `func_08034C94` 的实现一致：

  ScheduleSet (12 B):
      +00 u32 select            Thumb 选择函数地址（最低位为 1）
      +04 u32 count             变体槽数
      +08 u32 schedules         指向 count 个 Schedule* 的数组

  Schedule (8 B):
      +00 u16 count
      +02 u16 padding
      +04 u32 events            指向 count 个 ScheduleEvent 的数组

  ScheduleEvent (8 B):
      +00 u16 time              06:00 起的分钟数
      +02 u16 padding
      +04 u32 route             指向 Route；可以为 0

  Route (12 B):
      +00 u32 points            指向 TimedKey[] 或 RouteStep[]；可以为 0
      +04 u16 count
      +06 i16 x
      +08 i16 y
      +0A u16 map:10, facing:2, stepMode:1, reserved:3

  路径点使用 8 字节步长，不是旧实现的 4 字节：
      TimedKey (8 B):  u16 time; i16 value; u32 vertical:1, reserved:31
      RouteStep (8 B): i16 value; u16 speed; u16 duration; u8 flags; u8 padding

`stepMode` 为 1 时 points 是 RouteStep[]，否则是 TimedKey[]。

用法：
  python extract_schedules.py                      # 自动找 HMCN.gba -> ./schedules
  python extract_schedules.py HMCN.gba schedules

输出：
  schedules.txt    可读文本
  schedules.json   结构化数据（组 / 变体 / 事件 / 路径点）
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
SCAN_END = 0x080F3834
SCHEDULE_MIN = 0x080F12DC
SCHEDULE_MAX = 0x080F3834
TIME_BASE = 6 * 60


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


def _i16(rom, addr):
    return struct.unpack_from("<h", rom, addr - ROM_BASE)[0]


def _u32(rom, addr):
    return struct.unpack_from("<I", rom, addr - ROM_BASE)[0]


def _in_rom(rom, addr):
    return ROM_BASE <= addr < ROM_BASE + len(rom)


def _in_schedule(rom, addr):
    return SCHEDULE_MIN <= addr < SCHEDULE_MAX and addr + 4 <= ROM_BASE + len(rom)


def time_label(minutes):
    total = minutes + TIME_BASE
    return "%02d:%02d" % ((total // 60) % 24, total % 60)


def is_valid_schedule(rom, address):
    """校验一个 Schedule 对象及其事件指针范围。"""
    if not _in_schedule(rom, address) or address + 8 > ROM_BASE + len(rom):
        return False
    count = _u16(rom, address)
    pad = _u16(rom, address + 2)
    events = _u32(rom, address + 4)
    if not (1 <= count <= 64) or pad != 0 or not _in_schedule(rom, events):
        return False
    for i in range(count):
        at = events + i * 8
        if at + 8 > ROM_BASE + len(rom):
            return False
        if _u16(rom, at + 2) != 0:
            return False
        route = _u32(rom, at + 4)
        if route != 0 and not _in_schedule(rom, route):
            return False
    return True


def read_route(rom, address):
    """读取 Route 头及其路径点；越界返回 None。"""
    if not address or address + 12 > ROM_BASE + len(rom):
        return None
    points = _u32(rom, address)
    count = _u16(rom, address + 4)
    flags = _u16(rom, address + 10)
    step_mode = (flags >> 12) & 1
    out = {
        "address": address,
        "pointCount": count,
        "pointType": "step" if step_mode else "timed",
        "x": _i16(rom, address + 6),
        "y": _i16(rom, address + 8),
        "map": flags & 0x3FF,
        "facing": (flags >> 10) & 3,
        "stepMode": step_mode,
        "points": [],
    }
    if points == 0:
        return out
    for i in range(count):
        at = points + i * 8
        if at + 8 > ROM_BASE + len(rom):
            break
        if step_mode:
            out["points"].append({
                "value": _i16(rom, at),
                "speed": _u16(rom, at + 2),
                "duration": _u16(rom, at + 4),
                "flags": _u8(rom, at + 6),
                "padding": _u8(rom, at + 7),
            })
        else:
            word = _u32(rom, at + 4)
            out["points"].append({
                "time": _u16(rom, at),
                "coord": _i16(rom, at + 2),
                "isY": bool(word & 1),
                "value": _i16(rom, at + 2),
                "vertical": word & 1,
            })
    return out


def parse_schedules(rom):
    groups = []
    for address in range(SCAN_BEGIN, SCAN_END, 4):
        if address + 12 > ROM_BASE + len(rom):
            break
        fn = _u32(rom, address)
        count = _u32(rom, address + 4)
        array = _u32(rom, address + 8)
        if not (0x08000000 <= fn < 0x080D0000) or not (fn & 1):
            continue
        if not (1 <= count <= 64) or array % 4 or not _in_schedule(rom, array):
            continue
        variants = []
        present = 0
        ok = True
        for i in range(count):
            pointer = _u32(rom, array + i * 4)
            if pointer == 0:
                variants.append({"slot": i, "present": False})
                continue
            if not is_valid_schedule(rom, pointer):
                ok = False
                break
            present += 1
            entries = []
            event_count = _u16(rom, pointer)
            events = _u32(rom, pointer + 4)
            for k in range(event_count):
                at = events + k * 8
                time = _u16(rom, at)
                route = _u32(rom, at + 4)
                entry = {
                    "time": time,
                    "timeLabel": time_label(time),
                    "script": route,  # 旧字段名保留；实际是 Route*
                    "route": route,
                }
                if route:
                    info = read_route(rom, route)
                    if info is not None:
                        entry.update({
                            "x": info["x"],
                            "y": info["y"],
                            "pointCount": info["pointCount"],
                            "pointType": info["pointType"],
                            "map": info["map"],
                            "facing": info["facing"],
                            "stepMode": info["stepMode"],
                            "points": info["points"],
                        })
                entries.append(entry)
            variants.append({
                "slot": i,
                "present": True,
                "address": pointer,
                "entries": entries,
            })
        if not ok or present == 0:
            continue
        groups.append({
            "header": address,
            "fn": fn,
            "fnAddress": fn & ~1,
            "array": array,
            "slotCount": count,
            "variants": variants,
        })
    return groups


def render_text(groups):
    lines = [
        "# 角色日程（ScheduleSet）完整导出", "",
        "共 %d 组，每组一个选择函数 + 一个日程指针数组。" % len(groups),
        "时间 = 从早上 6:00 起的分钟数；路径点为 8 字节 TimedKey/RouteStep。", "",
    ]
    for g, group in enumerate(groups):
        lines.append(
            "## 组 %d  header=0x%X  fn=0x%X  数组=0x%X  %d 项"
            % (g, group["header"], group["fn"], group["array"], group["slotCount"])
        )
        for i, variant in enumerate(group["variants"]):
            if not variant["present"]:
                lines.append("  - 变体 %d: 无" % i)
                continue
            lines.append(
                "  - 变体 %d: 0x%X  %d 条"
                % (i, variant["address"], len(variant["entries"]))
            )
            for entry in variant["entries"]:
                lines.append(
                    "      %s  pos(%d, %d)  route=0x%X  %s %d points"
                    % (
                        entry["timeLabel"],
                        entry.get("x", 0),
                        entry.get("y", 0),
                        entry["route"],
                        entry.get("pointType", "?"),
                        entry.get("pointCount", 0),
                    )
                )
        lines.append("")
    while lines and lines[-1] == "":
        lines.pop()
    return "\n".join(lines) + "\n"


def main(argv=None):
    ap = argparse.ArgumentParser(
        description="从 HMCN ROM 提取角色日程（ScheduleSet/Schedule/Route）。",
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
