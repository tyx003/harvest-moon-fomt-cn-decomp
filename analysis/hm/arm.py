"""Thumb-1 (ARM7TDMI) machine-code decoding for `hm disasm --mode arm`.

Pure Python, no external toolchain. Covers all 19 Thumb-1 instruction formats
plus the 32-bit BL pair. Anything unrecognised decodes to ``.word`` rather than
raising, so a stray data byte never aborts a listing.

Scope note: this decodes *engine* machine code. Event-script bytecode is a
different instruction set entirely -- use ``hm disasm --script`` for that.
"""
from __future__ import annotations

BASE = 0x08000000

LO = ['r0', 'r1', 'r2', 'r3', 'r4', 'r5', 'r6', 'r7']
HI = {8: 'r8', 9: 'r9', 10: 'sl', 11: 'fp', 12: 'ip', 13: 'sp', 14: 'lr', 15: 'pc'}
COND = ['eq', 'ne', 'cs', 'cc', 'mi', 'pl', 'vs', 'vc',
        'hi', 'ls', 'ge', 'lt', 'gt', 'le', '', '']   # 0xF is SWI, not a condition

ALU = ['ands', 'eors', 'lsls', 'lsrs', 'asrs', 'adcs', 'sbcs', 'rors',
       'tst', 'negs', 'cmp', 'cmn', 'orrs', 'muls', 'bics', 'mvns']


def _reg(n):
    return LO[n] if n < 8 else HI[n]


def _rlist(mask):
    regs = [LO[i] for i in range(8) if mask & (1 << i)]
    return '{' + ', '.join(regs) + '}'


def _sext11(v):
    return v - (1 << 11) if v & (1 << 10) else v


def _sext8(v):
    return v - (1 << 8) if v & 0x80 else v


def thumb_bl_target(rom, addr):
    """Target of a 32-bit Thumb BL at addr, or None if addr is not a BL."""
    if not rom.has(addr, 4):
        return None
    h1, h2 = rom.u16(addr), rom.u16(addr + 2)
    if (h1 & 0xF800) != 0xF000 or (h2 & 0xD000) != 0xD000:
        return None
    s = (h1 >> 10) & 1
    imm10 = h1 & 0x3FF
    j1 = (h2 >> 13) & 1
    j2 = (h2 >> 11) & 1
    imm11 = h2 & 0x7FF
    i1 = 1 - (j1 ^ s)
    i2 = 1 - (j2 ^ s)
    v = (s << 24) | (i1 << 23) | (i2 << 22) | (imm10 << 12) | (imm11 << 1)
    if s:
        v -= 1 << 25
    return addr + 4 + v


def decode_thumb(rom, addr):
    """Decode one Thumb-1 instruction.

    Returns ``(size, text)``. Never raises for a legal read.
    """
    h = rom.u16(addr)
    top5 = h >> 11                     # bits 15..11
    top8 = h >> 8
    rd = h & 7
    rs = (h >> 3) & 7

    # ---- 19 BL (32-bit): 1111 0... ; must precede other 0xE-/0xF- groups
    if (h & 0xF800) == 0xF000:
        t = thumb_bl_target(rom, addr)
        if t is not None:
            return 4, 'bl       0x%08X' % t
        return 2, '.word    0x%04X' % h

    # ---- 1 move shifted register: 000 op(2) offset5 Rs Rd
    if (h & 0xE000) == 0x0000 and (h & 0x1800) != 0x1800:
        op = (h >> 11) & 3
        off = (h >> 6) & 0x1F
        m = ['lsls', 'lsrs', 'asrs'][op] if op < 3 else None
        if m:
            if m == 'lsls' and off == 0:
                return 2, 'movs     %s, %s' % (LO[rd], LO[rs])
            shown = 32 if (m in ('lsrs', 'asrs') and off == 0) else off
            return 2, '%s     %s, %s, #%d' % (m, LO[rd], LO[rs], shown)
        return 2, '.word    0x%04X' % h

    # ---- 2 add/subtract: 00011 I op Rnn(3) Rs Rd
    if (h & 0xF800) == 0x1800:
        imm = (h >> 10) & 1
        is_sub = (h >> 9) & 1
        arg = (h >> 6) & 7
        m = 'subs' if is_sub else 'adds'
        if imm:
            return 2, '%s     %s, %s, #%d' % (m, LO[rd], LO[rs], arg)
        return 2, '%s     %s, %s, %s' % (m, LO[rd], LO[rs], LO[arg])

    # ---- 3 move/compare/add/subtract immediate: 001 op Rd offset8
    if (h & 0xE000) == 0x2000:
        op = (h >> 11) & 3
        imm = h & 0xFF
        m = ['movs', 'cmp', 'adds', 'subs'][op]
        return 2, '%s     %s, #%d' % (m, LO[(h >> 8) & 7], imm)

    # ---- 4 ALU operations: 010000 op(4) Rs Rd
    if (h & 0xFC00) == 0x4000:
        op = (h >> 6) & 0xF
        m = ALU[op]
        if m in ('tst', 'cmp', 'cmn'):
            return 2, '%s     %s, %s' % (m, LO[rd], LO[rs])
        if m in ('negs', 'mvns'):
            return 2, '%s     %s, %s' % (m, LO[rd], LO[rs])
        return 2, '%s     %s, %s' % (m, LO[rd], LO[rs])

    # ---- 5 hi-register ops / branch exchange: 010001 op(2) H1 H2 Rs Rd
    if (h & 0xFC00) == 0x4400:
        op = (h >> 8) & 3
        rdn = ((h >> 4) & 8) | rd
        rsn = ((h >> 3) & 8) | rs
        if op == 3:
            return 2, 'bx       %s' % _reg(rsn)
        if op == 2 and h == 0x46C0:
            return 2, 'nop'
        m = ['add', 'cmp', 'mov'][op]
        return 2, '%s     %s, %s' % (m, _reg(rdn), _reg(rsn))

    # ---- 6 PC-relative load: 01001 Rt(10..8) word8(7..0)
    if (h & 0xF800) == 0x4800:
        imm = (h & 0xFF) * 4
        pc = (addr + 4) & ~3
        return 2, 'ldr      %s, [pc, #%d]\t@ 0x%08X' % (LO[(h >> 8) & 7], imm, pc + imm)

    # ---- 7 / 8 load/store with register offset & sign-extended
    if (h & 0xF000) == 0x5000:
        bit9 = (h >> 9) & 1
        rb, ro = (h >> 3) & 7, (h >> 6) & 7
        if bit9 == 0:
            op = ['str', 'strb', 'ldr', 'ldrb'][((h >> 10) & 2) | ((h >> 9) & 1)]
            # bits: 11=L(load) 10=B(byte)
            op = ('ldr' if (h >> 11) & 1 else 'str') + ('b' if (h >> 10) & 1 else '')
            return 2, '%s     %s, [%s, %s]' % (op, LO[rd], LO[rb], LO[ro])
        s = (h >> 10) & 1
        hh = (h >> 11) & 1
        op = {(0, 0): 'strh', (0, 1): 'ldrsb', (1, 0): 'ldrh', (1, 1): 'ldrsh'}[(hh, s)]
        return 2, '%s     %s, [%s, %s]' % (op, LO[rd], LO[rb], LO[ro])

    # ---- 9 load/store immediate offset: 011 B L off5 Rb Rd
    if (h & 0xE000) == 0x6000:
        imm = ((h >> 6) & 0x1F)
        load = (h >> 11) & 1
        byte = (h >> 12) & 1
        op = ('ldr' if load else 'str') + ('b' if byte else '')
        if byte:
            return 2, '%s     %s, [%s, #%d]' % (op, LO[rd], LO[(h >> 3) & 7], imm)
        return 2, '%s     %s, [%s, #%d]' % (op, LO[rd], LO[(h >> 3) & 7], imm * 4)

    # ---- 10 load/store halfword immediate: 1000 L off5 Rb Rd
    if (h & 0xF000) == 0x8000:
        imm = ((h >> 6) & 0x1F) * 2
        op = 'ldrh' if (h >> 11) & 1 else 'strh'
        return 2, '%s     %s, [%s, #%d]' % (op, LO[rd], LO[(h >> 3) & 7], imm)

    # ---- 11 SP-relative load/store: 1001 L Rd word8
    if (h & 0xF000) == 0x9000:
        imm = (h & 0xFF) * 4
        op = 'ldr' if (h >> 11) & 1 else 'str'
        return 2, '%s      %s, [sp, #%d]' % (op, LO[(h >> 8) & 7], imm)

    # ---- 12 load address: 1010 SP Rd word8
    if (h & 0xF000) == 0xA000:
        imm = (h & 0xFF) * 4
        base = 'sp' if (h >> 11) & 1 else 'pc'
        if base == 'pc':
            return 2, 'add      %s, pc, #%d\t@ 0x%08X' % (LO[(h >> 8) & 7], imm, ((addr + 4) & ~3) + imm)
        return 2, 'add      %s, sp, #%d' % (LO[(h >> 8) & 7], imm)

    # ---- 13 add offset to stack pointer: 1011 0000 S word7
    if (h & 0xFF00) == 0xB000:
        imm = (h & 0x7F) * 4
        return 2, '%s      sp, #%d' % ('sub' if (h >> 7) & 1 else 'add', imm)

    # ---- 14 push/pop: 1011 L 10 R rlist
    if (h & 0xF600) == 0xB400:
        load = (h >> 11) & 1
        rbit = (h >> 8) & 1
        regs = [LO[i] for i in range(8) if (h & (1 << i))]
        if rbit:
            regs.append('pc' if load else 'lr')
        return 2, '%s      {%s}' % ('pop' if load else 'push', ', '.join(regs))

    # ---- 15 multiple load/store: 1100 L Rb rlist
    if (h & 0xF000) == 0xC000:
        op = 'ldmia' if (h >> 11) & 1 else 'stmia'
        return 2, '%s    %s!, %s' % (op, LO[(h >> 8) & 7],
                                     '{' + ', '.join(LO[i] for i in range(8) if h & (1 << i)) + '}')

    # ---- 16 / 17 conditional branch, SWI: 1101 cond soffset8
    if (h & 0xF000) == 0xD000:
        cond = (h >> 8) & 0xF
        if cond == 0xF:
            return 2, 'swi      %d' % (h & 0xFF)
        t = addr + 4 + _sext8(h & 0xFF) * 2
        if cond == 0xE:
            return 2, 'udf      0x%04X' % h
        return 2, 'b%-7s 0x%08X' % (COND[cond], t)

    # ---- 18 unconditional branch: 11100 offset11
    if (h & 0xF800) == 0xE000:
        t = addr + 4 + _sext11(h & 0x7FF) * 2
        return 2, 'b        0x%08X' % t

    return 2, '.word    0x%04X' % h


def is_return(text):
    """True if this instruction is a plausible function epilogue marker.

    This ROM's functions end either with ``bx lr`` or with the tail-call idiom
    ``pop {..}; pop {r0}; bx r0`` -- i.e. *any* ``bx`` register counts.
    """
    return text.startswith('bx ') or (text.startswith('pop ') and ', pc}' in text)


def disasm_func(rom, addr, end=None, count=40):
    """Linear Thumb-1 sweep.

    Stops at ``end`` (exclusive) if given, otherwise after ``count``
    instructions or at the first return instruction -- whichever comes first.
    Pass ``--end`` to list a range that contains early returns.
    """
    out = []
    a = addr
    stopped_at_return = False
    while len(out) < count:
        if end is not None and a >= end:
            break
        if not rom.has(a, 2):
            break
        size, text = decode_thumb(rom, a)
        out.append((a, rom.bytes_at(a, size), text))
        a += size
        if end is None:
            if is_return(text):
                stopped_at_return = True
                break
            if text == '.word    0x0000':
                break
    if end is None:
        while out and out[-1][2] == '.word    0x0000':
            out.pop()
    return out, stopped_at_return


def format_line(addr, raw, text):
    return '  0x%08X  %-10s %s' % (addr, ' '.join('%02x' % b for b in raw), text)
