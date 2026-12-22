#!/usr/bin/env python3
"""extract_actors.py -- 从 HMCN ROM 提取"角色/actor 表"（名字 + 脚本里对白/出场统计）。

说明：角色 ID 本身没有一张 ROM 常量表——它们是事件脚本里 call 的参数；
     ID → 名字的对应表在编辑器里是人工确认后写进 src/data_actors.inc 的
     （45 个有名字，其余只有数字）。本工具输出：

      1) 名字表（读 src/data_actors.inc；没有则为空）
      2) 脚本里每个角色 ID 的使用统计（与 map_editor_cli --actors 相同算法）：
         - speaker   说完台词次数（call 0x02C 的 actor 参数）
         - position  出场定位次数（call 0x002）
         - animation 播放动画次数（call 0x00D）
         - hide      隐藏次数（call 0x00F）
         - facing    面向次数（call 0x005）
         - portraits 出现过的立绘编号及次数（来自 call 0x02F 的紧邻前一个参数）
         - samples   最多 3 句样例台词（对白调用前一个 push 的文本索引）
         - events / speakEvents  出现 / 说话的前两个事件 id
      3) 这些统计的一个 CSV 表

用法：
  python extract_actors.py                         # 自动找 HMCN.gba → ./actors
  python extract_actors.py HMCN.gba actors

输出（<out>/）：
  actors.json  全部统计
  actors.txt   可读表
  actors.csv   id,name,speaker,position,animation,hide,facing,portraits,sample（UTF-8 BOM）

依赖：同目录 extract_scripts.py（脚本解码 + 文本解码）。
"""

from __future__ import annotations

import argparse
import csv
import json
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import extract_scripts as es  # noqa: E402

ACTOR_NAMES_INC = os.path.join(HERE, "..", "src", "data_actors.inc")


def find_rom(arg):
    if arg:
        return arg
    for cand in (os.environ.get("HMCN_ROM"),
                 os.path.join(os.getcwd(), "HMCN.gba"),
                 os.path.abspath(os.path.join(HERE, "..", "..", "HMCN.gba"))):
        if cand and os.path.isfile(cand):
            return cand
    return "HMCN.gba"


def load_actor_names():
    """读 src/data_actors.inc：{id, "名字"} → dict。"""
    names = {}
    try:
        text = open(ACTOR_NAMES_INC, encoding="utf-8").read()
    except OSError:
        return names
    for m in re.finditer(r"\{(\d+),\s*\"([^\"]*)\"\}", text):
        names[int(m.group(1))] = m.group(2)
    return names


def new_stats():
    return {"speaker": 0, "position": 0, "animation": 0, "hide": 0, "facing": 0,
            "portraits": {}, "samples": [], "events": [], "speakEvents": []}


def collect_actor_stats(rom):
    """与 map_editor_cli --actors 相同的统计（逐指令模拟参数栈）。"""
    decoder = es.TextDecoder(rom)
    func_names = es.load_func_names()
    stats = {}
    table_off = es.SCRIPT_TABLE - 0x08000000
    for index in range(1, es.SCRIPT_COUNT):
        ptr = struct.unpack_from("<I", rom, table_off + index * 4)[0]
        if ptr == 0:
            continue
        chunks = es.read_script_container(rom, ptr)
        if chunks is None:
            continue
        code = chunks["code"]
        body = code[4:] if len(code) >= 4 else b""
        insns = es.disassemble(body, func_names)
        texts = es.parse_strings(chunks["str"], decoder)
        event_id = index * 2

        args = []
        kinds = []                       # 'imm' 或 'var'
        last_portrait = -1
        for i, ins in enumerate(insns):
            op = ins["opcode"]
            if op in (0x23, 0x22, 0x17):
                args.append(ins["operand"])
                kinds.append("imm")
                continue
            if op == 0x13:
                args.append(ins["operand"])
                kinds.append("var")
                continue
            if op == 0x21:
                func_id = ins["operand"]

                def imm(back):
                    if len(args) < back:
                        return -1
                    idx = len(args) - back
                    if kinds[idx] != "imm":
                        return -1
                    return args[idx]

                if func_id == 0x2F:
                    v = imm(1)
                    if v >= 0:
                        last_portrait = v
                elif func_id == 0x2C:
                    v = imm(1)
                    if v >= 0:
                        entry = stats.setdefault(v, new_stats())
                        entry["speaker"] += 1
                        if (len(entry["speakEvents"]) < 2
                                and (not entry["speakEvents"]
                                     or entry["speakEvents"][-1] != event_id)):
                            entry["speakEvents"].append(event_id)
                        if last_portrait >= 0:
                            key = str(last_portrait)
                            entry["portraits"][key] = \
                                entry["portraits"].get(key, 0) + 1
                        # 向后最多看 5 条指令，找对白调用前一个 push 的文本索引
                        for k in range(i + 1, min(len(insns), i + 6)):
                            nxt = insns[k]
                            if nxt["opcode"] == 0x21:
                                fid = nxt["operand"]
                                if 0x021 <= fid <= 0x024 and k > 0:
                                    push = insns[k - 1]
                                    if (push["opcode"] in (0x23, 0x22, 0x17)
                                            and push["operand"] is not None
                                            and push["operand"] < len(texts)
                                            and len(entry["samples"]) < 3):
                                        entry["samples"].append(texts[push["operand"]])
                                break
                            if nxt["opcode"] == 0x21 or nxt["opcode"] == 0x20:
                                break
                elif func_id == 0x002:
                    v = imm(4)
                    if v >= 0:
                        entry = stats.setdefault(v, new_stats())
                        entry["position"] += 1
                        if not entry["events"] or entry["events"][-1] != event_id:
                            entry["events"].append(event_id)
                elif func_id == 0x00D:
                    v = imm(2)
                    if v >= 0:
                        stats.setdefault(v, new_stats())["animation"] += 1
                elif func_id == 0x00F:
                    v = imm(1)
                    if v >= 0:
                        stats.setdefault(v, new_stats())["hide"] += 1
                elif func_id == 0x005:
                    v = imm(2)
                    if v >= 0:
                        stats.setdefault(v, new_stats())["facing"] += 1
                args.clear()
                kinds.clear()
                continue
            if 0x18 <= op <= 0x1E:
                args.clear()
                kinds.clear()
    return stats


def main(argv=None):
    ap = argparse.ArgumentParser(
        description="从 HMCN ROM 提取角色/actor 表（名字 + 脚本使用统计）。",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="示例：\n"
               "  python extract_actors.py\n"
               "  python extract_actors.py HMCN.gba actors")
    ap.add_argument("rom_pos", nargs="?", help="HMCN.gba（同 --rom）")
    ap.add_argument("out_pos", nargs="?", help="输出目录（同 --out）")
    ap.add_argument("--rom", default=None, help="HMCN.gba 路径")
    ap.add_argument("--out", default="actors", help="输出目录（默认 ./actors）")
    args = ap.parse_args(argv)

    rom_path = args.rom or args.rom_pos or find_rom(None)
    if not os.path.isfile(rom_path):
        ap.error("找不到 HMCN.gba，请用 --rom 指定")
    outdir = args.out_pos or args.out
    os.makedirs(outdir, exist_ok=True)
    with open(rom_path, "rb") as f:
        rom = f.read()

    names = load_actor_names()
    stats = collect_actor_stats(rom)
    rows = []
    for actor_id in sorted(stats):
        entry = stats[actor_id]
        rows.append({
            "id": actor_id,
            "name": names.get(actor_id, ""),
            "speaker": entry["speaker"],
            "position": entry["position"],
            "animation": entry["animation"],
            "hide": entry["hide"],
            "facing": entry["facing"],
            "portraits": entry["portraits"],
            "samples": entry["samples"],
            "events": entry["events"],
            "speakEvents": entry["speakEvents"],
        })
    with open(os.path.join(outdir, "actors.json"), "w", encoding="utf-8") as f:
        json.dump(rows, f, ensure_ascii=False, indent=1)
    with open(os.path.join(outdir, "actors.csv"), "w", newline="",
              encoding="utf-8-sig") as f:
        wr = csv.writer(f)
        wr.writerow(["id", "name", "speaker", "position", "animation",
                     "hide", "facing", "portraits", "sample"])
        for r in rows:
            portraits = ",".join(
                str(int(k)) for k, _v in sorted(
                    r["portraits"].items(), key=lambda kv: int(kv[0]))[:3])
            sample = r["samples"][0] if r["samples"] else ""
            if len(sample) > 28:
                sample = sample[:28] + "…"
            wr.writerow([r["id"], r["name"], r["speaker"], r["position"],
                         r["animation"], r["hide"], r["facing"], portraits, sample])
    lines = ["id   spk   pos   anim  hide  face  portraits        name/sample"]
    for r in rows:
        portraits = ",".join(
            str(int(k)) for k, _v in sorted(
                r["portraits"].items(), key=lambda kv: int(kv[0]))[:3])
        sample = r["samples"][0] if r["samples"] else ""
        lines.append("%-4d %-5d %-5d %-5d %-5d %-5d %-16s %s %s"
                     % (r["id"], r["speaker"], r["position"], r["animation"],
                        r["hide"], r["facing"], portraits, r["name"],
                        sample.replace("\n", " ")))
    with open(os.path.join(outdir, "actors.txt"), "w", encoding="utf-8",
              newline="\n") as f:
        f.write("\n".join(lines) + "\n")
    print("actors: %d ids (%d named) -> %s"
          % (len(rows), sum(1 for r in rows if r["name"]), outdir))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
