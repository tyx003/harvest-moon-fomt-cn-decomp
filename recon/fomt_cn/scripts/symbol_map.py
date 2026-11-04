#!/usr/bin/env python3
"""Generate or check data/generated/symbol_address_map.json against nm output.

Usage:
  symbol_map.py --write <data_dir> <elf>    regenerate the map
  symbol_map.py --check <data_dir> <elf>    compare; exit 1 if drifted

Why: asm/ and src/ labels used to keep Stan's US addresses, and because the CN
layout drifted the address inside a symbol name was usually NOT the symbol's
real address. In 2026-11 every `func_*`/`sub_*` label was renamed to its own
project address, so the drift model (SEGMENTS/EXCEPTIONS) is retired: a
mismatch now means someone re-introduced a reference-address name.
The remaining known offenders are C++ class names (`Unk_0800BC58`,
`Unk_Actor_0809BFE8`) and one decorated C name; see `mismatches`.
"""
import json
import re
import subprocess
import sys
from pathlib import Path

ROM_SHA1 = "12671948b0aafa155237973fc709fc21348c07c7"

# Retired in 2026-11. Every `func_*`/`sub_*` label was renamed to the symbol's
# own project address, so "real - name" is 0 across the board; the old
# piecewise-constant drift table no longer describes anything.
SEGMENTS = []

# Names that still embed a reference address (C++ classes / decorated C names).
EXCEPTIONS = []


def collect(elf):
    out = subprocess.run(["arm-none-eabi-nm", elf], capture_output=True, text=True, check=True).stdout
    mism = []
    match = 0
    total = 0
    for line in out.splitlines():
        p = line.split()
        if len(p) < 3 or p[1] not in "TtWw":
            continue
        try:
            real = int(p[0], 16)
        except ValueError:
            continue
        name = p[2]
        m = re.match(r"^(func|sub)_([0-9A-Fa-f]{8})", name)
        if not m:
            continue
        total += 1
        named = int(m.group(2), 16)
        if named == real:
            match += 1
            continue
        d = real - named
        mism.append({
            "symbol": name,
            "name_address": "0x%08X" % named,
            "real_address": "0x%08X" % real,
            "delta": ("+0x%X" % d) if d >= 0 else ("-0x%X" % -d),
        })
    return {"total_with_addr": total, "match": match, "mismatch": len(mism)}, mism


def main():
    mode, data_dir, elf = sys.argv[1], sys.argv[2], sys.argv[3]
    target = Path(data_dir) / "generated" / "symbol_address_map.json"
    counts, mism = collect(elf)

    if mode == "--write":
        import datetime
        now = datetime.datetime.now().astimezone().isoformat(timespec="seconds")
        doc = {
            "_generated": {
                "rom_sha1": ROM_SHA1,
                "generator": "symbol_map.py",
                "source": "nm " + Path(elf).name,
                "derived_from": now,
            },
            "rule": "符号名已统一为本项目地址（2026-11 重命名）；地址与名字不一致的残留列在 mismatches",
            "derivation": "重命名后 drift 恒为 0，旧的分段常数模型已退役（SEGMENTS/EXCEPTIONS 均为空）",
            "staleness_rule": (
                "当 pre-commit 的 symbol_map.py --check 报告新增漂移值，"
                "或现有段的条数变化超过 5% 时，必须重新归纳并更新此文件；"
                "不要只改几个数字让它变绿"
            ),
            "last_check": now,
            "counts": counts,
            "segments": [{"name_addr_lo": "0x%08X" % a, "name_addr_hi": "0x%08X" % b, "delta": ("+0x%X" % d) if d >= 0 else ("-0x%X" % -d)} for a, b, d in SEGMENTS],
            "exceptions": [{"name_addr": "0x%08X" % a, "delta": ("+0x%X" % d) if d >= 0 else ("-0x%X" % -d)} for a, d in EXCEPTIONS],
            "mismatches": mism,
        }
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        print("symbol_map: wrote %d mismatch(es), %d match(es)" % (counts["mismatch"], counts["match"]))
        return 0

    if mode == "--check":
        if not target.exists():
            print("error: %s missing; run symbol_map.py --write" % target, file=sys.stderr)
            return 3
        old = json.loads(target.read_text(encoding="utf-8"))
        old_m = old.get("mismatches") or []
        if old_m == mism:
            print("symbol_map: up to date (%d mismatch)" % len(mism))
            return 0
        old_set = {(x["symbol"], x["real_address"]) for x in old_m}
        new_set = {(x["symbol"], x["real_address"]) for x in mism}
        added = sorted(new_set - old_set)[:5]
        removed = sorted(old_set - new_set)[:5]
        print("error: symbol_address_map.json is stale", file=sys.stderr)
        print("       stored %d, actual %d" % (len(old_m), len(mism)), file=sys.stderr)
        for a in added:
            print("       + %s @ %s" % a, file=sys.stderr)
        for r in removed:
            print("       - %s @ %s" % r, file=sys.stderr)
        print("       fix: python scripts/symbol_map.py --write <data> <elf>", file=sys.stderr)
        return 1

    print("usage: symbol_map.py --write|--check <data_dir> <elf>", file=sys.stderr)
    return 3


if __name__ == "__main__":
    sys.exit(main())
