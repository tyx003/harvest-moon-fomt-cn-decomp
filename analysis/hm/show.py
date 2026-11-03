"""Reading-oriented view of a script: semantic blocks, not raw bytecode."""
from __future__ import annotations

from . import opcodes
from . import text as TEXT

# 0x1B beq, 0x1C bne, 0x1D bge, 0x19 blt, 0x1A ble, 0x1E bgt
CMP_OPS = {0x1B: "==", 0x1C: "!=", 0x1D: ">=", 0x19: "<", 0x1A: "<=", 0x1E: ">"}
PRODUCERS = ("push", "call", "cond")


def parse(rom, entry):
    base = int(entry["addr"], 16)
    code = rom.bytes_at(base + entry["layout"]["code_off"] + 8 + 4,
                        entry["layout"]["code_len"] - 4)
    ins = []
    i = 0
    while i < len(code):
        op = code[i] & 0x7F
        if op == 0xFF:
            break
        sz = opcodes.size_of(op)
        raw = code[i:i + sz]
        d = {"off": i, "sz": sz, "op": op, "raw": raw}
        if op in (0x23, 0x22, 0x17):
            d["k"] = "push"
            if op == 0x23:
                d["v"] = raw[1]
            elif op == 0x22:
                d["v"] = int.from_bytes(raw[1:3], "little")
            else:
                d["v"] = int.from_bytes(raw[1:5], "little")
        elif op == 0x21:
            d["k"] = "call"; d["v"] = int.from_bytes(raw[1:5], "little")
        elif 0x18 <= op <= 0x1E:
            d["k"] = "jmp" if op == 0x18 else "jcc"
            d["v"] = int.from_bytes(raw[1:5], "little")
        elif op == 0x20:
            d["k"] = "end"; d["v"] = None
        elif op == 0x24:
            d["k"] = "switch"; d["v"] = int.from_bytes(raw[1:5], "little")
        else:
            d["k"] = "other"; d["v"] = op
        ins.append(d)
        i += sz
    return ins


def collapse_cond(ins):
    """X Y cmp [jcc] push0 jmp push1  ->  cond(op, first=X, second=Y)"""
    out, i = [], 0
    while i < len(ins):
        if (i + 2 < len(ins) and ins[i]["k"] in PRODUCERS
                and ins[i + 1]["k"] in PRODUCERS and ins[i + 2]["op"] == 0x12):
            jcc = ins[i + 3] if i + 3 < len(ins) and ins[i + 3]["k"] == "jcc" else None
            j = i + 4 if jcc else i + 3
            if (j + 2 < len(ins) and ins[j]["k"] == "push" and ins[j]["v"] == 0
                    and ins[j + 1]["k"] == "jmp"
                    and ins[j + 2]["k"] == "push" and ins[j + 2]["v"] == 1):
                out.append({
                    "off": ins[i]["off"],
                    "sz": ins[j + 2]["off"] + ins[j + 2]["sz"] - ins[i]["off"],
                    "k": "cond", "op": ins[i + 2]["op"], "v": None,
                    "first": ins[i], "second": ins[i + 1],
                    "rel": CMP_OPS.get(jcc["op"]) if jcc else None,
                })
                i = j + 3
                continue
        out.append(ins[i]); i += 1
    return out


def make_blocks(ins):
    items, pend, poffs = [], [], []
    for x in ins:
        if x["k"] == "push":
            pend.append(x["v"]); poffs.append(x["off"]); continue
        it = {"off": x["off"], "end": x["off"] + x["sz"], "k": x["k"],
              "v": x["v"], "args": list(pend), "arg_offs": list(poffs)}
        if x["k"] == "cond":
            it["first"], it["second"], it["rel"] = x["first"], x["second"], x["rel"]
        items.append(it)
        pend, poffs = [], []
    blocks, cur = [], []
    for it in items:
        cur.append(it)
        if it["k"] in ("jcc", "jmp", "end", "switch"):
            blocks.append(cur); cur = []
    if cur:
        blocks.append(cur)
    return blocks


def offset_map(blocks):
    """Map every instruction offset covered by a block to that block index."""
    m = {}
    for i, b in enumerate(blocks):
        for it in b:
            for o in it.get("arg_offs", []):
                m[o] = i
            m[it["off"]] = i
    return m


def jump_targets(rom, entry):
    """Read the JUMP block.

    Returns (metadata, table):
      table    - (optionIndex, codeOffset) pairs, indices 1,2,3,... consecutive
      metadata - leading pairs that are NOT part of that suffix (may be empty)

    The suffix rule is the only thing verified to work: the real jump table is
    always the longest run whose option indices count up from 1.
    """
    base = int(entry["addr"], 16)
    if entry["layout"]["jump_len"] == 0:
        return [], []
    size = rom.u32(base + 4)
    p = base + 12
    end = base + size
    while p < end - 8:
        tag = rom.bytes_at(p, 4).decode("latin-1").strip()
        ln = rom.u32(p + 4)
        if tag == "JUMP":
            # JUMP 块 = 两段 8 字节条目: 前段看起来像 (id, 非代码值)，后段才是 (id, code_offset)
            # 实测 #469: 前段 (1,4)(2,-1)，后段 (1,7979)(2,8053)
            pairs = []
            for k in range(0, ln, 8):
                pairs.append((rom.u32(p + 8 + k), rom.u32(p + 8 + k + 4)))
            # 真正的跳转表是「索引从 1 连续递增」的最长后缀：
            #   #811: (1,4)(4,-1) | (1,309)(2,341)(3,373)(4,405)
            #   #469: (1,4)(2,-1) | (1,7979)(2,8053)
            best, best_at = [], len(pairs)
            for start in range(len(pairs)):
                cand = pairs[start:]
                if all(cand[k][0] == k + 1 and 0 < cand[k][1] < 0x100000
                       for k in range(len(cand))):
                    if len(cand) > len(best):
                        best, best_at = cand, start
            return pairs[:best_at], best
        p += 8 + ln + (ln & 1)
    return [], []


def reachable(blocks, extra_targets=()):
    """BFS from B0 over jcc/jmp offsets plus switch jump-table targets."""
    off_to_block = offset_map(blocks)
    for t in extra_targets:
        nb = off_to_block.get(t)
        if nb is not None:
            pass
    seen, queue = {0}, [0]
    while queue:
        bi = queue.pop()
        b = blocks[bi]
        for it in b:
            if it["k"] in ("jcc", "jmp", "switch"):
                tgt = it["v"]
                nb = off_to_block.get(tgt)
                if nb is not None and nb not in seen:
                    seen.add(nb); queue.append(nb)
        last = b[-1]["k"]
        if last not in ("jmp", "end") and bi + 1 < len(blocks) and (bi + 1) not in seen:
            seen.add(bi + 1); queue.append(bi + 1)
    return seen


def _prod(p, calls):
    if p is None:
        return "?"
    k = p["k"]
    if k == "push":
        return str(p["v"])
    if k == "call":
        nm = calls.get(p["v"])
        return "call0x%03X%s" % (p["v"], "[" + nm + "]" if nm else "")
    if k == "cond":
        return "(%s)" % _cond_text(p, calls)
    return "op%02X" % p["v"]


def _cond_text(c, calls):
    rel = c.get("rel")
    if rel is None:
        return "%s ? %s (unknown cond)" % (_prod(c["first"], calls), _prod(c["second"], calls))
    # 语义方向: second OP first  (push A; push B; cmp; bge 读作 B >= A)
    return "%s %s %s" % (_prod(c["second"], calls), rel, _prod(c["first"], calls))


def _item_text(it, calls):
    k = it["k"]
    if k == "cond":
        return "if(" + _cond_text(it, calls) + ")"
    if k == "call":
        nm = calls.get(it["v"])
        args = ",".join(str(a) for a in it["args"]) if it["args"] else "-"
        return "call 0x%03X%s [%s]" % (it["v"], (" (" + nm + ")") if nm else "", args)
    if k == "switch":
        return "switch[%d]" % it["v"]
    if k == "end":
        return "end"
    nm = opcodes.NAME.get(it["v"])
    return nm if nm else "op%02X (unknown)" % it["v"]


def _dedupe(lines, with_offsets=None, limit=10):
    """Same-type runs longer than `limit` collapse to head5 + ... + tail1."""
    if len(lines) <= limit:
        return lines
    kinds = {"if" if l.startswith("if(") else l for l in lines}
    if kinds <= {"if", "or", "and"} and lines and lines[0].startswith("if("):
        ops = [l for l in lines if l in ("or", "and")]
        unit = lines[0]
        if ops:
            return ["%s %s ...  × %d" % (unit, ops[0], len(lines))]
        return [unit + "  × %d" % len(lines)]
    return lines[:5] + ["... (%d more)" % (len(lines) - 6)] + lines[-1:]


def render(rom, entry, calls, strings=None):
    ins = collapse_cond(parse(rom, entry))
    blocks = make_blocks(ins)
    jmeta, jtable = jump_targets(rom, entry)
    jt = [t for _, t in jtable]
    reach = reachable(blocks, jt)
    om = offset_map(blocks)
    unmapped = [t for t in jt if t not in om]
    partial = bool(unmapped)
    off_to_block = offset_map(blocks)
    out = []
    for i, b in enumerate(blocks):
        start, end = b[0]["off"], b[-1]["end"]
        tag = "" if (partial or i in reach) else "  [no path found]"
        out.append("B%-2d  0x%04X..0x%04X%s" % (i, start, end, tag))
        # 结尾的跳转单独处理（要引用块号）
        body = b[:-1] if b[-1]["k"] in ("jcc", "jmp", "switch") else b
        last = b[-1] if b[-1]["k"] in ("jcc", "jmp", "switch") else None
        lines = [_item_text(it, calls) for it in body]
        for l in _dedupe(lines):
            out.append("    " + l)
        if last is None:
            continue
        if last["k"] == "switch":
            out.append("    switch[%d]" % last["v"])
            # 选择肢文本: call 0x024 的末尾 len(table) 个参数即各选项的 STR 下标。
            # 只在 #469 这类脚本上验证过; 其它脚本机制不同 (如 #811 用 0x047)。
            opt_idx = None
            for it in blocks:
                for x in it:
                    if x["k"] == "call" and x["v"] == 0x024 and x["args"]:
                        n = len(jtable)
                        if n and len(x["args"]) >= n:
                            opt_idx = x["args"][-n:]
            if not jtable:
                out.append("      (jump table not parsed)")
            for k, (oi, tgt) in enumerate(jtable):
                nb = off_to_block.get(tgt)
                ref = ("B%d (0x%X)" % (nb, tgt)) if nb is not None else ("0x%X (no block)" % tgt)
                txt = ""
                if opt_idx and k < len(opt_idx) and strings and opt_idx[k] < len(strings):
                    txt = "  [%d] %s" % (opt_idx[k], strings[opt_idx[k]].replace("\n", " / "))
                out.append("      (%d) -> %s%s" % (oi, ref, txt))
            continue
        tgt = last["v"]
        nb = off_to_block.get(tgt)
        ref = ("B%d (0x%X)" % (nb, tgt)) if nb is not None else ("0x%X (no block)" % tgt)
        if last["k"] == "jcc":
            argtxt = ",".join(str(a) for a in last["args"]) if last["args"] else "stack"
            out.append("    if(%s) -> %s" % (argtxt, ref))
        else:
            out.append("    jmp -> %s" % ref)

    return out, blocks, reach, partial, unmapped, jmeta, jtable
