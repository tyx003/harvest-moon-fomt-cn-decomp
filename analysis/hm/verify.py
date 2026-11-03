"""Minimal verifier: only checks curated/calls.json anchors."""
from __future__ import annotations
import json
import sys
from pathlib import Path

ANCHOR = 16


def _load_json(p):
    return json.loads(Path(p).read_text(encoding="utf-8"))


def verify_calls(rom, data_dir, baseline_sha1, todo_only=False):
    """Return exit code."""
    path = Path(data_dir) / "curated" / "calls.json"
    if not path.exists():
        print("error: %s not found" % path, file=sys.stderr)
        return 3
    try:
        doc = _load_json(path)
    except Exception as e:
        print("error: %s is not valid JSON: %s" % (path, e), file=sys.stderr)
        return 3

    calls = doc.get("calls") or {}

    todo, errors, warns, oks = [], [], [], []
    for cid in sorted(calls, key=lambda k: int(k, 0) if k.lower().startswith("0x") else 0):
        entry = calls[cid]
        ev = entry.get("evidence")
        if not ev or entry.get("needs_review"):
            todo.append((cid, entry.get("needs_review") or entry.get("confidence") or "?"))
            continue
        if "addr" not in ev or "bytes" not in ev:
            errors.append((cid, "evidence missing addr/bytes", "", ""))
            continue
        if rom is None:
            # 无 ROM（B1 / --todo）：只收集 todo，不做字节校验
            oks.append(cid)
            continue
        addr = int(ev["addr"], 0)
        want = ev["bytes"].lower().replace(" ", "")
        avail = rom.size - (addr - 0x08000000)
        if avail <= 0:
            errors.append((cid, "addr 0x%08X outside ROM" % addr, want, ""))
            continue
        take = min(ANCHOR, avail)
        got = rom.bytes_at(addr, take).hex()
        if len(want) != take * 2:
            errors.append((cid, "bytes length %d != %d" % (len(want), take * 2), want, got))
            continue
        if got != want:
            errors.append((cid, "addr 0x%08X bytes mismatch" % addr, want, got))
            continue
        if ev.get("verified_rom_sha1") != baseline_sha1:
            warns.append((cid, ev.get("verified_rom_sha1")))
        oks.append(cid)

    if todo_only:
        print("todo: %d entries" % len(todo))
        for cid, why in todo:
            print("  %-8s  %s" % (cid, why))
        return 0

    if not calls:
        print("error: curated/calls.json has no entries", file=sys.stderr)
        print("       (an empty file must not pass CI)", file=sys.stderr)
        return 1

    if errors:
        print("error: %d anchor(s) FAILED" % len(errors), file=sys.stderr)
        for cid, why, want, got in errors:
            print("  %-8s  %s" % (cid, why), file=sys.stderr)
            if got:
                print("            want %s" % want, file=sys.stderr)
                print("            got  %s" % got, file=sys.stderr)
    if warns:
        print("warn: %d anchor(s) verified against a different ROM" % len(warns), file=sys.stderr)
        for cid, sha in warns:
            print("  %-8s  verified_rom_sha1=%s" % (cid, sha), file=sys.stderr)
    if todo:
        print("error: %d entr%s need review (no anchor or needs_review:true)"
              % (len(todo), "y" if len(todo) == 1 else "ies"), file=sys.stderr)
        for cid, why in todo:
            print("  %-8s  %s" % (cid, why), file=sys.stderr)

    print("verify: %d ok, %d warn, %d error, %d todo"
          % (len(oks), len(warns), len(errors), len(todo)))
    return 1 if (errors or todo) else 0
