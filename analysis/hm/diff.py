"""Instruction-level diff between a built function and its original.

Answers the one question that decides what to change next: *what kind* of
difference is left?

    kind   mnemonics or immediates differ   -> change the C source shape
    reg    same instruction, different regs -> change declaration/expression order
    order  same instructions, different order -> split expressions / reorder deps
    len    one side has extra instructions  -> prologue/epilogue or inlining

Colours are ANSI; pass colour=False for plain markers.
"""
from __future__ import annotations

from . import arm as A

RESET = "\x1b[0m"
COLOURS = {
    "kind": "\x1b[91m",    # bright red
    "reg": "\x1b[93m",     # bright yellow
    "order": "\x1b[96m",   # bright cyan
    "len": "\x1b[95m",     # bright magenta
}


def _norm(text):
    """Split an instruction into (mnemonic, registers, immediates)."""
    parts = text.split(None, 1)
    mnem = parts[0] if parts else ""
    rest = parts[1] if len(parts) > 1 else ""
    regs, imms = [], []
    for tok in rest.replace(",", " ").replace("[", " ").replace("]", " ").split():
        t = tok.strip()
        if not t:
            continue
        if t.startswith("#") or t.startswith("0x") or t[:1].isdigit() or t[:1] == "-":
            imms.append(t)
        elif t.startswith("r") or t in ("sp", "lr", "pc", "fp", "ip", "sl"):
            regs.append(t)
        else:
            imms.append(t)
    return mnem, tuple(regs), tuple(imms)


def decode_range(rom, lo, hi):
    out, a = [], lo
    while a < hi:
        if not rom.has(a, 2):
            break
        size, text = A.decode_thumb(rom, a)
        out.append((a, rom.bytes_at(a, size), text))
        a += size
    return out


def _lcs(a, b):
    """LCS over mnemonics; returns list of (i, j) index pairs."""
    n, m = len(a), len(b)
    prev = [0] * (m + 1)
    table = [[0] * (m + 1) for _ in range(n + 1)]
    for i in range(n - 1, -1, -1):
        for j in range(m - 1, -1, -1):
            if a[i][0] == b[j][0]:
                table[i][j] = table[i + 1][j + 1] + 1
            else:
                table[i][j] = max(table[i + 1][j], table[i][j + 1])
    pairs, i, j = [], 0, 0
    while i < n and j < m:
        if a[i][0] == b[j][0]:
            pairs.append((i, j))
            i += 1
            j += 1
        elif table[i + 1][j] >= table[i][j + 1]:
            i += 1
        else:
            j += 1
    return pairs


def compare(built_rom, want_rom, lo, hi, colour=True):
    """Return (lines, summary) comparing the built range against the original."""
    built = decode_range(built_rom, lo, hi)
    want = decode_range(want_rom, lo, hi)
    bk = [_norm(t) for _, _, t in built]
    wk = [_norm(t) for _, _, t in want]

    def paint(kind, text):
        if not colour:
            return text
        return COLOURS[kind] + text + RESET

    def fmt(side, inst, kind=None):
        a, raw, text = inst
        line = "  %s 0x%08X  %-10s %s" % (side, a, " ".join("%02x" % x for x in raw), text)
        return paint(kind, line) if kind else line

    lines, summary = [], {"kind": 0, "reg": 0, "order": 0, "len": 0}
    pairs = _lcs(bk, wk)
    bi = wi = 0

    def flush_gap(b_from, b_to, w_from, w_to):
        """A gap on either side: same instructions reordered, or extra ones."""
        bg = [built[i] for i in range(b_from, b_to)]
        wg = [want[j] for j in range(w_from, w_to)]
        if not bg and not wg:
            return
        if bg and wg and sorted(x[1] for x in bg) == sorted(x[1] for x in wg):
            summary["order"] += 1
            lines.append(paint("order", "  ~ order differs (same instructions)"))
            for x in wg:
                lines.append(fmt("W", x))
            for x in bg:
                lines.append(fmt("B", x))
            return
        summary["len"] += 1
        lines.append(paint("len", "  ~ length differs (W=%d, B=%d)" % (len(wg), len(bg))))
        for x in wg:
            lines.append(fmt("W", x))
        for x in bg:
            lines.append(fmt("B", x))

    for i, j in pairs:
        flush_gap(bi, i, wi, j)
        b = bk[i]
        w = wk[j]
        if b[1] != w[1] and b[2] == w[2]:
            summary["reg"] += 1
            lines.append(paint("reg", "  ! registers differ"))
            lines.append(fmt("W", want[j]))
            lines.append(fmt("B", built[i]))
        elif b[2] != w[2]:
            summary["kind"] += 1
            lines.append(paint("kind", "  ! immediate/operand differs"))
            lines.append(fmt("W", want[j]))
            lines.append(fmt("B", built[i]))
        bi, wi = i + 1, j + 1
    flush_gap(bi, len(built), wi, len(want))
    return lines, summary


def verdict(summary):
    """One-line recommendation derived from the dominant difference class."""
    order = ["kind", "order", "len", "reg"]
    for k in order:
        if summary.get(k):
            return {
                "kind": "改 C 写法（类型/控制流/中间变量）：指令种类或立即数不同",
                "order": "拆表达式或调整依赖顺序：指令相同但顺序不同",
                "len": "查内联与函数边界：一侧多了指令",
                "reg": "调整变量声明/表达式顺序让分配对上；必要时用 permuter",
            }[k]
    return "完全一致"
