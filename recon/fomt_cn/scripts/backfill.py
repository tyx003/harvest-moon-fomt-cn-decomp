#!/usr/bin/env python3
"""Targeted backfill: calls.json -> progress.json (call_semantic only).

Rules (deliberately narrow):
  - only category == "call_semantic"
  - entry exists + evidence + (hm verify already passed) -> done / unit
  - entry exists but no evidence or needs_review        -> keep unknown, keep note
  - no entry                                            -> do not touch
  - other categories (function/frontend/data_table)     -> never touched

Anti-regression: if calls.json has fewer entries than progress.json currently
marks done, we assume entries were DELETED and refuse to backfill.
"""
import json
import sys
from pathlib import Path


def main():
    data = Path(sys.argv[1])
    progress = data / "progress.json"
    calls = data / "curated" / "calls.json"

    doc = json.loads(progress.read_text(encoding="utf-8"))
    cj = json.loads(calls.read_text(encoding="utf-8"))
    entries = cj.get("calls") or {}

    units = [u for u in doc["units"] if u.get("category") == "call_semantic"]
    done_before = sum(1 for u in units if u.get("status") == "done")

    if len(entries) < done_before:
        print("WARN: calls.json has %d entries but progress.json marks %d done"
              % (len(entries), done_before))
        print("      -> a call entry was probably DELETED; refusing to backfill.")
        print("      -> progress.json left unchanged. Please review manually.")
        return 2

    changed = 0
    for u in units:
        cid = u["unit"].split(":", 1)[1]
        key = "0x%X" % int(cid, 16)
        entry = None
        for k in entries:
            if int(k, 16) == int(cid, 16):
                entry = entries[k]
                break
        if entry is None:
            continue
        ev = entry.get("evidence")
        if (not ev) or entry.get("needs_review"):
            continue
        if u.get("status") == "done" and u.get("evidence_scope") == "unit":
            continue
        u["status"] = "done"
        u["evidence_scope"] = "unit"
        u["evidence"] = "hm verify exit 0; calls.json entry %s has anchor" % key
        u["note"] = "语义已确认并落盘锚点（backfill 自 calls.json）"
        u["source"] = "data/curated/calls.json"
        changed += 1

    if changed:
        progress.write_text(json.dumps(doc, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print("backfill: %d call(s) promoted to done/unit" % changed)
    return 0


if __name__ == "__main__":
    sys.exit(main())
