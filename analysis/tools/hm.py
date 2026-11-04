#!/usr/bin/env python3
"""hm - Harvest Moon FOMT CN reverse-engineering CLI (stage 0+1)."""
from __future__ import annotations
import argparse
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(HERE))

from hm.rom import Rom
from hm import disasm as D
from hm import arm as A
from hm import diff as DIFF
from hm.verify import verify_calls
from hm import gen as GEN
from hm import render as RENDER
from hm import text as TEXT
from hm import show as SHOW

DATA = HERE / "data"


def _load_rom(args):
    if args.rom:
        return Rom(args.rom)
    meta = DATA / "rom.json"
    if not meta.exists():
        raise SystemExit("no ROM: pass --rom or create data/rom.json")
    m = json.loads(meta.read_text(encoding="utf-8"))
    p = Path(m["file"])
    if not p.is_absolute():
        p = Path("D:/Gba") / p
    return Rom(p)


def _baseline_sha1():
    meta = DATA / "rom.json"
    if not meta.exists():
        return None
    return json.loads(meta.read_text(encoding="utf-8")).get("sha1")


def cmd_rom(args):
    rom = _load_rom(args)
    print("file :", rom.path)
    print("size :", rom.size)
    print("sha1 :", rom.sha1)
    b = _baseline_sha1()
    if b:
        print("meta :", "MATCH" if b == rom.sha1 else "MISMATCH (expected %s)" % b)
        if b != rom.sha1:
            return 1
    return 0


def _load_calls_raw():
    p = DATA / "curated" / "calls.json"
    if not p.exists():
        return {}
    try:
        d = json.loads(p.read_text(encoding="utf-8"))
    except Exception:
        return {}
    out = {}
    for k, v in (d.get("calls") or {}).items():
        out[int(k, 16)] = v.get("name", "?")
    return out


def _load_calls():
    p = DATA / "curated" / "calls.json"
    if not p.exists():
        return {}
    try:
        d = json.loads(p.read_text(encoding="utf-8"))
    except Exception:
        return {}
    out = {}
    for k, v in (d.get("calls") or {}).items():
        out["0x%X" % int(k, 16)] = v.get("name", "?")
    return out


def _evidence_tail(rom, addr):
    hexs, trunc = D.evidence_bytes(rom, addr, 16)
    print()
    print("  evidence_addr : 0x%08X" % addr)
    print("  evidence_bytes: " + " ".join(hexs[i:i+2] for i in range(0, len(hexs), 2)))
    if trunc:
        print("  truncated     : true")
    print("  rom_sha1      : " + rom.sha1)


def cmd_disasm_arm(rom, args):
    """Disassemble ARM7TDMI machine code (Thumb-1)."""
    addr = int(args.addr, 0)
    if not rom.has(addr, 2):
        print("error: 0x%08X outside ROM" % addr, file=sys.stderr)
        return 3
    end = int(args.end, 0) if args.end else None
    count = args.count if args.count is not None else 60
    insns, hit_return = A.disasm_func(rom, addr, end=end, count=count)
    print("# ARM/Thumb machine code (Thumb-1), NOT VM bytecode")
    print("#   start=0x%08X  end=%s  insns=%d"
          % (addr, ("0x%08X" % end) if end else "-", len(insns)))
    print("#   note: for ARM-state code use objdump (see SKILL.md \u00a78.1)")
    if hit_return:
        print("#   stopped at the first return; pass --end to list a wider range")
    print()
    for a, raw, text in insns:
        print(A.format_line(a, raw, text))
    _evidence_tail(rom, addr)
    return 0


def cmd_disasm(args):
    rom = _load_rom(args)
    if args.script is None and args.addr is None:
        print("error: need --addr or --script", file=sys.stderr)
        return 3
    if args.mode == "arm":
        if args.addr is None:
            print("error: --mode arm needs --addr (and optionally --end)", file=sys.stderr)
            return 3
        return cmd_disasm_arm(rom, args)
    if args.script is not None:
        sp = DATA / "generated" / "scripts.json"
        if not sp.exists():
            print("error: scripts.json missing; run hm gen --only scripts", file=sys.stderr)
            return 3
        doc = json.loads(sp.read_text(encoding="utf-8"))
        entry = next((x for x in doc.get("scripts", []) if x["index"] == args.script), None)
        if entry is None:
            print("error: script %d not found" % args.script, file=sys.stderr)
            return 3
        base = int(entry["addr"], 16)
        code = rom.bytes_at(base + entry["layout"]["code_off"] + 8 + 4, entry["layout"]["code_len"] - 4)
        print("# VM bytecode (script #%d), NOT ARM machine code" % args.script)
        print("#   base=0x%08X  code_off=%d  code_len=%d  jump_len=%d  str_count=%d"
              % (base, entry["layout"]["code_off"], entry["layout"]["code_len"],
                 entry["layout"]["jump_len"], entry["layout"]["str_count"]))
        print("#   offset  addr      bytes                    disasm")
        try:
            lines, code_start, total = D.disasm_script(rom, entry, code, _load_calls())
        except D.UnknownOpcode as e:
            print("\n# ERROR: unknown opcode 0x%02X at offset 0x%X (addr 0x%08X)" % (e.op, e.offset, e.addr), file=sys.stderr)
            print("#        rest of the script was NOT parsed; do not trust a partial listing", file=sys.stderr)
            return 1
        for line in lines:
            print(line)
        return 0
    addr = int(args.addr, 0)
    for i in D.disasm(rom, addr, args.count if args.count is not None else 20):
        print("  " + i.format())
    _evidence_tail(rom, addr)
    return 0


def cmd_anchor(args):
    rom = _load_rom(args)
    addr = int(args.addr, 0)
    hexs, trunc = D.evidence_bytes(rom, addr, 16)
    obj = {
        "addr": "0x%08X" % addr,
        "bytes": hexs,
        "note": args.note or "",
        "verified_rom_sha1": rom.sha1,
    }
    if trunc:
        obj["truncated"] = True
    print(json.dumps(obj, indent=2, ensure_ascii=False))
    return 0


def _all_strings(rom, glyphs):
    """Yield (script_index, string_index, text, unknown_count) for every script."""
    out = []
    for idx in range(1, 1329):
        try:
            texts, unknowns, info = TEXT.script_strings(rom, glyphs, idx)
        except Exception:
            continue
        for k, (t, u) in enumerate(zip(texts, unknowns)):
            out.append((idx, k, t, u))
    return out


def _matches(text, needle):
    """Match within segments split by the unknown placeholder (never spans it)."""
    if needle == "\u25a1":
        return "\u25a1" in text
    if "\u25a1" not in text:
        return needle in text
    return any(needle in seg for seg in text.split("\u25a1"))


def cmd_find_text(args):
    rom = _load_rom(args)
    csv = DATA / "generated" / "glyphs.csv"
    if not csv.exists():
        print("error: glyphs.csv missing; run hm gen --only glyphs", file=sys.stderr)
        return 3
    glyphs = TEXT.GlyphMap(rom, csv)
    rows = _all_strings(rom, glyphs)
    needle = args.needle
    hits = [r for r in rows if _matches(r[2], needle)]
    print("find-text %r: %d hit(s) in %d strings" % (needle, len(hits), len(rows)))
    if args.by_script:
        by: dict = {}
        for idx, k, t, u in hits:
            by.setdefault(idx, []).append((k, t, u))
        for idx in sorted(by):
            print("  script #%d  (%d string(s))" % (idx, len(by[idx])))
            for k, t, u in by[idx]:
                mark = "  [\u25a1]" if u else ""
                print("    [%d]%s %s" % (k, mark, t.replace("\n", "\\n")))
    else:
        for idx, k, t, u in hits:
            mark = "  [\u25a1%d]" % u if u else ""
            print("  #%-5d [%d]%s %s" % (idx, k, mark, t.replace("\n", "\\n")))
    return 0


def cmd_show(args):
    rom = _load_rom(args)
    sp = DATA / "generated" / "scripts.json"
    if not sp.exists():
        print("error: scripts.json missing; run hm gen --only scripts", file=sys.stderr)
        return 3
    doc = json.loads(sp.read_text(encoding="utf-8"))
    entry = next((x for x in doc.get("scripts", []) if x["index"] == args.index), None)
    if entry is None:
        print("error: script %d not found" % args.index, file=sys.stderr)
        return 3
    calls = {}
    for k, v in _load_calls_raw().items():
        calls[k] = v
    # 先取字符串, 供 switch 选择肢标注用
    all_texts = []
    try:
        g = TEXT.GlyphMap(rom, DATA / "generated" / "glyphs.csv")
        texts, _u, _i = TEXT.script_strings(rom, g, args.index)
        all_texts = list(texts)
    except Exception:
        pass
    lines, blocks, reach, partial, unmapped, jmeta, jtable = SHOW.render(
        rom, entry, calls, all_texts)
    print("# script #%d  base=%s  code=%d  jump=%d  str=%d"
          % (args.index, entry["addr"], entry["layout"]["code_len"],
             entry["layout"]["jump_len"], entry["layout"]["str_count"]))
    print("# blocks=%d  reachable=%d  (semantic view; use `hm disasm --script %d` for raw bytecode)"
          % (len(blocks), len(reach), args.index))
    print("# note: [no path found] is a HEURISTIC (BFS over jcc/jmp targets plus the")
    print("#       script's JUMP table). switch arms are reached through the table,")
    print("#       because a 0x24 operand indexes it rather than naming a code offset.")
    if jmeta and len(jmeta) <= 4:
        ms = " ".join("(%d,%s)" % (i, "-1" if t == 0xFFFFFFFF else str(t)) for i, t in jmeta)
        print("# JUMP[metadata: %s]  (%d pair(s), excluded from the jump table)" % (ms, len(jmeta)))
    elif jmeta:
        print("# JUMP[unparsed: %d pair(s)]  prefix longer than 4, layout unknown" % len(jmeta))
    if jtable:
        ts = " ".join("(%d,0x%X)" % (i, t) for i, t in jtable)
        print("# JUMP[table: %s]  -> %d option(s)" % (ts, len(jtable)))
    if all_texts:
        print()
        print("# strings (%d)" % len(all_texts))
        for k, t in enumerate(all_texts):
            t = t.replace("\n", "\\n")
            print("#   [%d] %s" % (k, t[:96] + ("..." if len(t) > 96 else "")))

    print()
    for l in lines:
        print(l)
    return 0


def cmd_show_text(args):
    rom = _load_rom(args)
    csv = DATA / "generated" / "glyphs.csv"
    if not csv.exists():
        print("error: glyphs.csv missing; run hm gen --only glyphs", file=sys.stderr)
        return 3
    glyphs = TEXT.GlyphMap(rom, csv)
    try:
        texts, unknowns, info = TEXT.script_strings(rom, glyphs, args.index)
    except ValueError as e:
        print("error: %s" % e, file=sys.stderr)
        return 3
    print("script #%d  base=0x%08X size=%d  strings=%d"
          % (args.index, info["base"], info["size"], info["count"]))
    for i, (t, u) in enumerate(zip(texts, unknowns)):
        mark = "  [□%d]" % u if u else ""
        print("  [%d]%s %s" % (i, mark, t.replace("\n", "\\n")))
    return 0


def cmd_show_map(args):
    rom = _load_rom(args)
    maps_path = DATA / "generated" / "maps.json"
    if not maps_path.exists():
        print("error: maps.json missing; run hm gen --only maps", file=sys.stderr)
        return 3
    doc = json.loads(maps_path.read_text(encoding="utf-8"))
    entry = RENDER.load_map(doc, args.index)
    if entry is None:
        print("error: map %d not found" % args.index, file=sys.stderr)
        return 3
    rows, info = RENDER.decode_map(rom, entry)
    if rows is None:
        print("error: %s" % info.get("error"), file=sys.stderr)
        return 3
    st = RENDER.stats(rows)
    print("map #%d  %dx%d  tilemap0=%s  type=%s  size=%d  (%d cells, %d distinct, %d empty)"
          % (args.index, info["w"], info["h"], info["addr"], info["type"],
             info["decompressed_size"], st["cells"], st["distinct_tiles"], st["empty_cells"]))
    print()
    print(RENDER.render_grid(rows, cols=args.cols, mode=args.mode))
    return 0


def cmd_gen(args):
    rom = _load_rom(args)
    only = args.only or "opcodes_sizes"
    out_dir = DATA / "generated"
    out_dir.mkdir(parents=True, exist_ok=True)
    rc = 0
    if only in ("opcodes_sizes", "all"):
        doc, stats = GEN.gen_opcodes_sizes(rom)
        payload = {"_generated": {"rom_sha1": rom.sha1,
                                  "generator": "hm gen opcodes_sizes",
                                  "source": str(rom.path.name)},
                   "stats": stats}
        payload.update(doc)
        text = json.dumps(payload, ensure_ascii=False, indent=2) + "\n"
        target = out_dir / "opcodes_sizes.json"
        if args.check:
            old = target.read_text(encoding="utf-8") if target.exists() else ""
            if old != text:
                print("error: %s is stale" % target, file=sys.stderr)
                print("       run: hm gen --only opcodes_sizes", file=sys.stderr)
                rc = 1
            else:
                print("opcodes_sizes: up to date (%d opcodes)" % len(doc["opcodes"]))
        else:
            target.write_text(text, encoding="utf-8")
            print("opcodes_sizes: wrote %d opcodes, %d scripts parsed, %d overruns"
                  % (len(doc["opcodes"]), stats["scripts_parsed"], stats["operand_overruns"]))
    elif only == "maps":
        maps, mstats = GEN.gen_maps(rom)
        sampled_ok = sum(1 for s in mstats["tilemap_sampled"] if s.get("ok"))
        sampled_n = len(mstats["tilemap_sampled"])
        payload = {
            "_generated": {
                "rom_sha1": rom.sha1,
                "generator": "hm gen --only maps",
                "table_addr": "0x%08X" % GEN.MAP_TABLE,
                "table_addr_source": (
                    "hardcoded constant, verified: %d/%d entries have valid pointers in ROM, "
                    "tilemap sampled %d/%d parseable"
                ) % (GEN.MAP_COUNT - (1 if mstats["out_of_range_pointers"] else 0), GEN.MAP_COUNT, sampled_ok, sampled_n),
                "count": len(maps),
                "null_pointer_note": "pointer==0 means the layer does not exist for that map (legal)",
                "tilemap_length_method": (
                    "4-byte header: [type=0x70][decompressed_size: u24 LE], then GBA-style RLE "
                    "(flag bit set = 2-byte run duplicated, clear = literal). Decompress until "
                    "decompressed_size bytes. Verified: 66/66 maps decompress to exactly w*h*2."
                ),
                "tilemap_size_warning": "w*h*2 is the DECOMPRESSED size, not the stored byte length; never read w*h*2 bytes from the raw pointer",
                "stats": mstats,
            },
            "maps": maps,
        }
        text = json.dumps(payload, ensure_ascii=False, indent=2) + "\n"
        target = out_dir / "maps.json"
        if args.check:
            if not target.exists():
                print("error: %s missing" % target, file=sys.stderr); return 3
            old = json.loads(target.read_text(encoding="utf-8")).get("maps") or []
            if old == maps:
                print("maps: up to date (%d maps)" % len(maps))
            else:
                print("error: maps.json is stale (%d old vs %d new)" % (len(old), len(maps)), file=sys.stderr)
                for idx, field, a, b in GEN.diff_maps(old, maps):
                    print("       #%-3d %-16s %r -> %r" % (idx, field, a, b), file=sys.stderr)
                print("       run: hm gen --only maps", file=sys.stderr)
                rc = 1
        else:
            target.write_text(text, encoding="utf-8")
            print("maps: wrote %d maps (tilemap sampled %d/%d ok)" % (len(maps), sampled_ok, sampled_n))
    elif only == "scripts":
        scripts, bad = GEN.gen_scripts(rom)
        payload = {
            "_generated": {
                "rom_sha1": rom.sha1,
                "generator": "hm gen --only scripts",
                "table_addr": "0x%08X" % GEN.SCRIPT_TABLE,
                "table_addr_source": "hardcoded constant, verified against ROM analysis",
                "script_addr_source": "read from table at table_addr + index*4",
                "count": len(scripts),
            },
            "scripts": scripts,
        }
        if bad:
            payload["_generated"]["bad"] = bad[:10]
        text = json.dumps(payload, ensure_ascii=False, indent=2) + "\n"
        target = out_dir / "scripts.json"
        if args.check:
            if not target.exists():
                print("error: %s missing" % target, file=sys.stderr); return 3
            old = json.loads(target.read_text(encoding="utf-8")).get("scripts") or []
            new = scripts
            if old == new:
                print("scripts: up to date (%d scripts)" % len(new))
            else:
                print("error: scripts.json is stale (%d old vs %d new)" % (len(old), len(new)), file=sys.stderr)
                for idx, field, a, b in GEN.diff_scripts(old, new):
                    print("       #%-5d %-14s %r -> %r" % (idx, field, a, b), file=sys.stderr)
                print("       run: hm gen --only scripts", file=sys.stderr)
                rc = 1
        else:
            target.write_text(text, encoding="utf-8")
            print("scripts: wrote %d scripts, %d bad" % (len(scripts), len(bad)))
    elif only == "glyphs":
        src = Path("/d/Gba/analysis/glyph_map_ocr.csv") if False else Path("D:/Gba/analysis/glyph_map_ocr.csv")
        if not src.exists():
            print("error: source CSV not found: %s" % src, file=sys.stderr)
            return 3
        target = out_dir / "glyphs.csv"
        text, stats = GEN.gen_glyphs(src, rom.sha1)
        if args.check:
            old = target.read_text(encoding="utf-8") if target.exists() else ""
            ok, problems = GEN.check_glyphs(old, src, rom.sha1)
            if ok:
                print("glyphs: up to date (%d rows, %d unknown)" % (stats["rows"], stats["unknown_count"]))
            else:
                print("error: %s is stale" % target, file=sys.stderr)
                for x in problems:
                    print("       " + x, file=sys.stderr)
                print("       run: hm gen --only glyphs", file=sys.stderr)
                rc = 1
        else:
            target.write_text(text, encoding="utf-8")
            print("glyphs: wrote %d rows, %d unknown" % (stats["rows"], stats["unknown_count"]))
    elif only == "syscalls":
        entries, sstats = GEN.gen_syscalls(rom)
        payload = {
            "_generated": {
                "rom_sha1": rom.sha1,
                "generator": "hm gen --only syscalls",
                "table_addr": sstats["table_addr"],
                "table_addr_source": (
                    "hardcoded constant, verified: the 590 entries are all Thumb code in ROM "
                    "and the `call 0x03D` dispatcher (0x08045734) indexes this table directly"
                ),
                "count": sstats["count"],
            },
            "stats": sstats,
            "syscalls": entries,
        }
        text = json.dumps(payload, ensure_ascii=False, indent=2) + "\n"
        target = out_dir / "syscalls.json"
        if args.check:
            if not target.exists():
                print("error: %s missing" % target, file=sys.stderr); return 3
            old = json.loads(target.read_text(encoding="utf-8")).get("syscalls") or []
            if old == entries:
                print("syscalls: up to date (%d entries, %d used)"
                      % (len(entries), sstats["used_by_scripts"]))
            else:
                print("error: syscalls.json is stale (%d old vs %d new)"
                      % (len(old), len(entries)), file=sys.stderr)
                for sid, field, a, b in GEN.diff_syscalls(old, entries):
                    print("       #%-4d %-10s %r -> %r" % (sid, field, a, b), file=sys.stderr)
                print("       run: hm gen --only syscalls", file=sys.stderr)
                rc = 1
        else:
            target.write_text(text, encoding="utf-8")
            print("syscalls: wrote %d entries (%d used, %d never used), %d families"
                  % (len(entries), sstats["used_by_scripts"], sstats["never_used"],
                     sstats["distinct_families"]))
    else:
        print("error: unknown table %r" % only, file=sys.stderr)
        return 3
    return rc


def _project_build():
    """Paths to the built ROM and the original, both as hm.rom.Rom."""
    root = DATA.parent.parent          # DATA = <repo>/analysis/data -> <repo>
    built = root / "recon" / "fomt_cn" / "hmcn.gba"
    orig = root / "recon" / "fomt_cn" / "rom" / "HMCN_original.gba"
    return built, orig


def cmd_diff(args):
    addr = int(args.addr, 0)
    end = int(args.end, 0) if args.end else None
    built_p, orig_p = _project_build()
    if not built_p.exists():
        print("error: %s missing (build first)" % built_p, file=sys.stderr)
        return 3
    if not orig_p.exists():
        print("error: %s missing" % orig_p, file=sys.stderr)
        return 3
    built = Rom(str(built_p))
    orig = Rom(str(orig_p))
    if end is None:
        # default: to the next function start, capped at 0x100 bytes
        end = addr + 0x100
    lines, summary = DIFF.compare(built, orig, addr, end, colour=not args.no_color)
    print("# diff 0x%08X..0x%08X   W = original (target)   B = built" % (addr, end))
    print("# classes: kind=指令种类/立即数  reg=寄存器分配  order=顺序  len=多/少指令")
    print()
    for l in lines:
        print(l)
    print()
    print(("%-8s" + "%6s" * 4) % ("summary", "kind", "reg", "order", "len"))
    print(("%-8s" + "%6d" * 4) % ("", summary["kind"], summary["reg"],
                                  summary["order"], summary["len"]))
    print()
    print("=> " + DIFF.verdict(summary))
    return 0


def cmd_stuck(args):
    """Record a stuck reason (and what was tried) for one unit in progress.json."""
    KINDS = ("shape", "alloc", "sched", "boundary", "barrier", "unknown")
    if args.kind and args.kind not in KINDS:
        print("error: --kind must be one of " + "/".join(KINDS), file=sys.stderr)
        return 3
    path = DATA / "progress.json"
    if not path.exists():
        print("error: %s missing" % path, file=sys.stderr)
        return 3
    doc = json.loads(path.read_text(encoding="utf-8"))
    units = doc.get("units") or []
    # unit ids look like "func:_call_via_fp@0x080D30F0"; accept any unique substring
    cands = [u for u in units if args.unit in u.get("unit", "")]
    if not cands:
        print("error: no unit contains %r" % args.unit, file=sys.stderr)
        return 3
    if len(cands) > 1:
        print("error: %r matches %d units; be more specific:" % (args.unit, len(cands)),
              file=sys.stderr)
        for u in cands[:8]:
            print("   " + u["unit"], file=sys.stderr)
        return 3
    hit = cands[0]
    if args.kind:
        hit["stuck_kind"] = args.kind
    if args.tried:
        tried = hit.setdefault("tried", [])
        if args.tried not in tried:
            tried.append(args.tried)
    path.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print("stuck: %s  kind=%s  tried=%s"
          % (hit["unit"], hit.get("stuck_kind", "-"), len(hit.get("tried", []))))
    return 0


def cmd_verify(args):
    # --todo 不需要 ROM（B1 CI 无 ROM 环境用）
    if args.todo:
        return verify_calls(None, DATA, _baseline_sha1() or "", todo_only=True)
    rom = _load_rom(args)
    b = _baseline_sha1()
    if not b:
        print("error: data/rom.json missing or has no sha1", file=sys.stderr)
        return 1
    return verify_calls(rom, DATA, b, todo_only=args.todo)


def main(argv=None):
    p = argparse.ArgumentParser(prog="hm")
    p.add_argument("--rom", help="ROM path (default: data/rom.json)")
    sub = p.add_subparsers(dest="cmd", required=True)

    s = sub.add_parser("rom", help="show ROM identity")
    s.set_defaults(func=cmd_rom)

    s = sub.add_parser("disasm", help="disassemble VM bytecode (address or script index)")
    s.add_argument("--mode", default="vm", choices=["vm", "arm"],
                   help="vm = event-script bytecode (default); arm = ARM7TDMI machine code (Thumb-1)")
    s.add_argument("--script", type=int, help="disassemble a whole script by index")
    s.add_argument("--addr", help="start address (required unless --script is given)")
    s.add_argument("--end", help="--mode arm only: stop address (exclusive)")
    s.add_argument("--count", type=int, default=None,
                   help="instruction count (vm --addr: default 20; arm: default 60)")
    s.set_defaults(func=cmd_disasm)

    s = sub.add_parser("anchor", help="emit an evidence anchor (16 raw bytes)")
    s.add_argument("--addr", required=True)
    s.add_argument("--note", default="")
    s.set_defaults(func=cmd_anchor)

    s = sub.add_parser("find-text", help="search decoded script text")
    s.add_argument("needle")
    s.add_argument("--by-script", action="store_true", help="group output by script instead of by string")
    s.set_defaults(func=cmd_find_text)

    s = sub.add_parser("show", help="semantic block view of one script")
    s.add_argument("index", type=int)
    s.set_defaults(func=cmd_show)

    s = sub.add_parser("show-text", help="decode one script's strings")
    s.add_argument("index", type=int)
    s.set_defaults(func=cmd_show_text)

    s = sub.add_parser("show-map", help="render one map as a text grid")
    s.add_argument("index", type=int)
    s.add_argument("--mode", default="kind", choices=["index", "kind", "filled"])
    s.add_argument("--cols", type=int, default=64)
    s.set_defaults(func=cmd_show_map)

    s = sub.add_parser("gen", help="generate data/generated/*")
    s.add_argument("--only", default="opcodes_sizes")
    s.add_argument("--check", action="store_true", help="compare only, do not write")
    s.set_defaults(func=cmd_gen)

    s = sub.add_parser("verify", help="verify curated/calls.json anchors")
    s.add_argument("--todo", action="store_true", help="list entries needing review")
    s.set_defaults(func=cmd_verify)

    s = sub.add_parser("diff", help="instruction-level diff: built vs original, one function")
    s.add_argument("--addr", required=True, help="function start address")
    s.add_argument("--end", help="stop address (default: start + 0x100)")
    s.add_argument("--no-color", action="store_true", help="plain output, no ANSI colours")
    s.set_defaults(func=cmd_diff)

    s = sub.add_parser("stuck", help="record why a unit is stuck (progress.json)")
    s.add_argument("--unit", required=True, help="unit id (suffix match allowed)")
    s.add_argument("--kind", help="shape | alloc | sched | boundary | barrier | unknown")
    s.add_argument("--tried", help="a source shape already tried, e.g. '&= ~1'")
    s.set_defaults(func=cmd_stuck)

    args = p.parse_args(argv)
    return args.func(args)


if __name__ == "__main__":
    sys.exit(main())
