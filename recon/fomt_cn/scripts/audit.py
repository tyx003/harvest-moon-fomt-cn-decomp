#!/usr/bin/env python3
"""Layer 3 audit report. Never fails CI."""
import json
import re
import sys
import collections
from pathlib import Path

DATA = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("D:/Gba/analysis/data")
OUT = Path(sys.argv[2]) if len(sys.argv) > 2 else Path("reports/audit.md")

doc = json.loads((DATA / "progress.json").read_text(encoding="utf-8"))
units = doc["units"]
mc = doc.get("_meta", {}).get("mapping_check", {})
counts = mc.get("counts", {})

by_obj = collections.defaultdict(list)
for u in units:
    if u.get("mapping_check") != "unchecked":
        continue
    ev = u.get("evidence") or ""
    m = re.search(r"build/\S+?\.o", ev)
    by_obj[m.group(0) if m else "(未知)"].append(u["unit"])

lines = []
lines.append("# 审计报告")
lines.append("")
lines.append("生成时间: %s" % doc.get("_meta", {}).get("generated_at", "?"))
lines.append("ROM: %s" % doc.get("_meta", {}).get("rom_file", "?"))
lines.append("")
lines.append("## mapping_check 三档")
lines.append("")
lines.append("| 档位 | 数量 | 含义 |")
lines.append("|---|---:|---|")
lines.append("| confirmed | %d | 源文件/头文件有 C/C++ 定义 |" % counts.get("confirmed", 0))
lines.append("| asm | %d | 来自 .incbin 原始字节或内联汇编 |" % counts.get("asm", 0))
lines.append("| unchecked | %d | 目标文件找不到源文件 |" % counts.get("unchecked", 0))
lines.append("| excluded | %d | RTTI/虚表符号 |" % counts.get("excluded", 0))
lines.append("")
lines.append("## unchecked 来源（按 obj）")
lines.append("")
lines.append("| obj | 函数数 | 说明 |")
lines.append("|---|---:|---|")
for obj, fns in sorted(by_obj.items(), key=lambda kv: -len(kv[1])):
    lines.append("| %s | %d | 无 C++ 源码，字节由 assets 的 .incbin 提供 |" % (obj, len(fns)))
lines.append("")
lines.append("合计 unchecked: %d" % sum(len(v) for v in by_obj.values()))
lines.append("")

OUT.parent.mkdir(parents=True, exist_ok=True)
OUT.write_text("\n".join(lines), encoding="utf-8")
print("\n".join(lines))
