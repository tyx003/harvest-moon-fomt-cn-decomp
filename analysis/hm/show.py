"""Reading-oriented view of a script: semantic blocks, not raw bytecode."""
from __future__ import annotations

from . import opcodes
from . import text as TEXT

# 0x1B beq, 0x1C bne, 0x1D bge, 0x19 blt, 0x1A ble, 0x1E bgt
CMP_OPS = {0x1B: "==", 0x1C: "!=", 0x1D: ">=", 0x19: "<", 0x1A: "<=", 0x1E: ">"}
# Value-producing instructions: a literal push, a call result, a folded
# comparison, and 0x13 pushv (reads local variable slot `ctx+0x1B8+n*4`).
PRODUCERS = ("push", "var", "call", "cond")
LOGIC_OPS = {0x0C: "and", 0x0D: "or"}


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
        elif op == 0x13:
            # pushv: pushes the value of local variable slot n (VM handler 0x0803F11A
            # reads *(ctx + 0x1B8 + n*4)). A value source, not an opaque "other".
            d["k"] = "var"; d["v"] = int.from_bytes(raw[1:5], "little")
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
    """Fold comparison chains into semantic items.

    Two shapes exist in the scripts, both starting with `X Y cmp`:

      A. boolean materialisation  X Y cmp jcc L1 push0 jmp L2  (L1:) push1
         -> a value-producing `cond` item (control flow is fully absorbed)

      B. bare branch              X Y cmp jcc L
         -> a `jcc` item carrying the relation, so the renderer can print
            `if(X < Y) -> L` instead of an uninformative `if(stack)`.
            This shape is ~66% of all jcc in the ROM.

    Operand order: the VM's cmp pushes sign(first - second), see _cond_text.
    """
    out, i = [], 0
    while i < len(ins):
        if (i + 2 < len(ins) and ins[i]["k"] in PRODUCERS
                and ins[i + 1]["k"] in PRODUCERS and ins[i + 2]["op"] == 0x12):
            jcc = ins[i + 3] if i + 3 < len(ins) and ins[i + 3]["k"] == "jcc" else None
            j = i + 4 if jcc else i + 3
            # A genuine boolean materialisation must have both branch targets
            # inside the construct, otherwise control flow would be lost by the
            # fold:  jcc -> push1,  jmp -> the instruction right after push1.
            if (j + 2 < len(ins) and ins[j]["k"] == "push" and ins[j]["v"] == 0
                    and ins[j + 1]["k"] == "jmp"
                    and ins[j + 2]["k"] == "push" and ins[j + 2]["v"] == 1
                    and jcc is not None
                    and jcc["v"] == ins[j + 2]["off"]
                    and ins[j + 1]["v"] == ins[j + 2]["off"] + ins[j + 2]["sz"]):
                out.append({
                    "off": ins[i]["off"],
                    "sz": ins[j + 2]["off"] + ins[j + 2]["sz"] - ins[i]["off"],
                    "k": "cond", "op": ins[i + 2]["op"], "v": None,
                    "first": ins[i], "second": ins[i + 1],
                    "rel": CMP_OPS.get(jcc["op"]) if jcc else None,
                    # The folded region is no longer a block of its own, but other
                    # branches may still target its labels (notably the join point
                    # right after `push 1`). Keep those offsets mapped.
                    "inner_offs": [ins[i + 3]["off"], ins[j]["off"],
                                   ins[j + 1]["off"], ins[j + 2]["off"],
                                   jcc["v"],
                                   ins[j + 2]["off"] + ins[j + 2]["sz"]],
                })
                i = j + 3
                continue
            if jcc is not None:
                # shape B: the cmp result is consumed straight by the branch
                out.append({
                    "off": ins[i]["off"],
                    "sz": jcc["off"] + jcc["sz"] - ins[i]["off"],
                    "k": "jcc", "op": jcc["op"], "v": jcc["v"],
                    "first": ins[i], "second": ins[i + 1],
                    "rel": CMP_OPS.get(jcc["op"]), "cond": True,
                    "inner_offs": [ins[i + 1]["off"], ins[i + 2]["off"], jcc["off"]],
                })
                i += 4
                continue
        # X not jcc  ->  the branch tests the logical negation of X
        # (0x11 handler 0x0803F0FE: pushes 1 when the popped value is 0)
        if (i + 2 < len(ins) and ins[i]["k"] in PRODUCERS
                and ins[i + 1]["k"] == "other" and ins[i + 1]["v"] == 0x11
                and ins[i + 2]["k"] == "jcc"):
            jcc = ins[i + 2]
            out.append({
                "off": ins[i]["off"],
                "sz": jcc["off"] + jcc["sz"] - ins[i]["off"],
                "k": "jcc", "op": jcc["op"], "v": jcc["v"],
                "not_of": ins[i],
                "inner_offs": [ins[i + 1]["off"], jcc["off"]],
            })
            i += 3
            continue
        out.append(ins[i]); i += 1
    return out


def make_blocks(ins):
    items, pend, poffs = [], [], []
    for x in ins:
        if x["k"] == "push":
            pend.append(x["v"]); poffs.append(x["off"]); continue
        it = {"off": x["off"], "end": x["off"] + x["sz"], "k": x["k"],
              "v": x["v"], "op": x.get("op"), "args": list(pend),
              "arg_offs": list(poffs)}
        if x["k"] == "cond":
            it["first"], it["second"], it["rel"] = x["first"], x["second"], x["rel"]
        if x.get("cond"):
            it["cond"] = True
            it["first"], it["second"], it["rel"] = x["first"], x["second"], x["rel"]
        if x.get("inner_offs"):
            it["inner_offs"] = list(x["inner_offs"])
        if x.get("not_of"):
            it["not_of"] = x["not_of"]
        items.append(it)
        pend, poffs = [], []
    blocks, cur = [], []
    for it in items:
        cur.append(it)
        if it["k"] in ("jcc", "jmp", "end", "switch"):
            blocks.append(cur); cur = []
    if cur:
        blocks.append(cur)
    # A materialised boolean (cond) is very often consumed by the next jcc:
    #     X Y cmp jcc ... push0 jmp push1 ... push1   <jcc target>
    # Merge that into one readable branch line instead of
    #     if(X < Y)
    #     if(stack) -> Bn
    # The same applies to short-circuit chains built with 0x0C and / 0x0D or:
    #     if(a) / if(b) / and -> Bn      becomes      if(a and b) -> Bn
    LOGIC = {0x0C: "and", 0x0D: "or"}
    for b in blocks:
        if not (len(b) >= 2 and b[-1]["k"] == "jcc" and not b[-1].get("cond")
                and b[-1].get("args") == []):
            continue
        # longest trailing run of cond / and / or items
        k = len(b) - 1
        while k >= 1:
            it = b[k - 1]
            if it["k"] == "cond" or (it["k"] == "other" and it["v"] in LOGIC):
                k -= 1
            else:
                break
        chain = b[k:-1]
        if not chain:
            continue
        if not any(it["k"] == "cond" for it in chain):
            continue
        # Keep every offset the removed items covered, including their pending
        # push offsets: branch targets may point at any of them, and losing them
        # silently disconnects the control-flow graph.
        offs = []
        for it in chain:
            offs.append(it["off"])
            offs.extend(it.get("arg_offs", []))
            offs.extend(it.get("inner_offs", []))
        b[-1]["cond_chain"] = chain
        b[-1]["inner_offs"] = offs
        del b[k:-1]
    return blocks


def offset_map(blocks):
    """Map every instruction offset covered by a block to that block index."""
    m = {}
    for i, b in enumerate(blocks):
        for it in b:
            for o in it.get("arg_offs", []):
                m[o] = i
            for o in it.get("inner_offs", []):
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
    """BFS from B0 over jcc/jmp offsets plus the script's jump-table code offsets.

    Branch semantics verified against the VM interpreter (0x0803ED54):
      - a jcc target is an ABSOLUTE byte offset within the script code
        (handler 0x0803F2AA: pc = operand, else pc += 5), so a fall-through
        edge must be added for anything that is not a jmp/end.
      - a 0x24 switch operand is NOT a code offset: it indexes the per-script
        jump data at *(ctx+0x20) (handler 0x0803F3D6), so switch arms are
        reached through `extra_targets` instead. A switch can still fall
        through (default offset <= 0 -> pc += 5), so keep that edge.
    """
    off_to_block = offset_map(blocks)
    seen, queue = set(), []
    if blocks:
        seen.add(0)
        queue.append(0)
    for t in extra_targets:
        nb = off_to_block.get(t)
        if nb is not None and nb not in seen:
            seen.add(nb)
            queue.append(nb)
    while queue:
        bi = queue.pop()
        b = blocks[bi]
        for it in b:
            if it["k"] in ("jcc", "jmp"):
                nb = off_to_block.get(it["v"])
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
    if k == "var":
        return "v%d" % p["v"]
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
    # Operand order verified against the VM (cmp handler 0x0803F230):
    #   r6 = stack[sp-1] = second pushed, r2 = stack[sp-2] = first pushed,
    #   cmp r2, r6  ->  pushes sign(first - second)  (+1 / 0 / -1)
    # and the jcc handlers jump when that sign satisfies the relation, e.g.
    #   blt (0x0803F2AA) jumps iff sign < 0  ->  first < second
    # So the source order is "first OP second", NOT the other way round.
    return "%s %s %s" % (_prod(c["first"], calls), rel, _prod(c["second"], calls))


def _chain_text(chain, calls):
    """Render a cond / and / or chain (RPN) as one infix expression."""
    LOGIC = {0x0C: "and", 0x0D: "or"}
    st = []
    for it in chain:
        if it["k"] == "cond":
            st.append(_cond_text(it, calls))
        else:
            op = LOGIC.get(it["v"], "?")
            b = st.pop() if st else "?"
            a = st.pop() if st else "?"
            st.append("%s %s %s" % (a, op, b))
    return st[-1] if st else "?"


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
        start = min([b[0]["off"]] + list(b[0].get("inner_offs", [])))
        end = b[-1]["end"]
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
            if last.get("not_of"):
                x = _prod(last["not_of"], calls)
                op = last["op"]
                if op == 0x1B:            # !X == 0   ->  X is truthy
                    out.append("    if(%s) -> %s" % (x, ref))
                elif op == 0x1C:          # !X != 0   ->  X is falsy
                    out.append("    if(!%s) -> %s" % (x, ref))
                else:
                    out.append("    if(!%s %s 0) -> %s"
                               % (x, CMP_OPS.get(op, "?"), ref))
            elif last.get("cond_chain"):
                out.append("    if(%s) -> %s" % (_chain_text(last["cond_chain"], calls), ref))
            elif last.get("cond"):
                out.append("    if(%s) -> %s" % (_cond_text(last, calls), ref))
            else:
                argtxt = ",".join(str(a) for a in last["args"]) if last["args"] else "stack"
                out.append("    if(%s) -> %s" % (argtxt, ref))
        else:
            out.append("    jmp -> %s" % ref)

    return out, blocks, reach, partial, unmapped, jmeta, jtable
