"""用 CN ROM 里 bl 指令的真实目标，修正符号表（写 symbol_overrides.txt）。"""
import os, re, struct, subprocess, sys

ANA = r'D:\Gba\analysis'
CN  = open(r'D:\Gba\HMCN.gba', 'rb').read()
BIN = open(r'D:\Gba\recon\fomt_cn\hmcn.gba', 'rb').read()
OBJDUMP = r'C:\ARMGNU\bin\arm-none-eabi-objdump.exe'
BASE = 0x08000000
OVR = os.path.join(ANA, 'symbol_overrides.txt')

def thm_bl_target(off):
    h1 = struct.unpack_from('<H', CN, off)[0]
    h2 = struct.unpack_from('<H', CN, off + 2)[0]
    if (h1 & 0xF800) != 0xF000 or (h2 & 0x8000) == 0:
        return None
    s = (h1 & 0x7FF) << 12 | (h2 & 0x7FF) << 1
    if s & (1 << 22):
        s -= (1 << 23)
    return (BASE + off + 4 + s) & 0xFFFFFFFF

def thm_mov_imm(off):
    """解出 Thumb-2 MOVW/MOVT 的 imm16；返回 (opcode, imm16)，opcode 4=MOVW 12=MOVT"""
    h1 = struct.unpack_from('<H', CN, off)[0]
    h2 = struct.unpack_from('<H', CN, off + 2)[0]
    if (h1 & 0xF800) != 0xF000:
        return None
    if ((h1 >> 8) & 0x3) != 0x2:
        return None
    op = (h1 >> 4) & 0xF
    if op not in (4, 12):
        return None
    i = (h1 >> 10) & 1
    imm4 = h1 & 0xF
    imm3 = (h2 >> 12) & 0x7
    imm8 = h2 & 0xFF
    return op, (imm4 << 12) | (i << 11) | (imm3 << 8) | imm8

def relocs(objpath):
    out = subprocess.run([OBJDUMP, '-r', objpath], capture_output=True, text=True).stdout
    sec = None
    res = []
    for l in out.splitlines():
        m = re.match(r'RELOCATION RECORDS FOR \[(\S+)\]', l)
        if m:
            sec = m.group(1)
            continue
        m = re.match(r'^([0-9a-f]{8})\s+(R_ARM\w+)\s+(\S+)', l)
        if m and sec == '.text':
            res.append((int(m.group(1), 16), m.group(2), m.group(3)))
    return res

def main(obj, cn_addr):
    objpath = os.path.join(r'D:\Gba\ref\fomt\build', obj)
    cn_start = int(cn_addr, 16)
    fixed = []
    call_set = {}     # bl 目标（偶数，不含 Thumb 位）
    abs_set = {}      # ldr 字面量（含 Thumb 位，优先级更高）
    half = {}      # name -> {'lo':imm16, 'hi':imm16}
    for off, typ, name in relocs(objpath):
        site = cn_start + off
        if site - BASE + 4 > len(CN):
            continue
        if typ == 'R_ARM_THM_CALL':
            tgt = thm_bl_target(site - BASE)
            if tgt is not None:
                call_set[name] = tgt
        elif typ in ('R_ARM_ABS32', 'R_ARM_TARGET1', 'R_ARM_REL32'):
            val = struct.unpack_from('<I', CN, site - BASE)[0]
            if 0x08000000 <= val < 0x09000000:
                abs_set[name] = val
        elif typ in ('R_ARM_THM_MOVW_ABS_NC', 'R_ARM_THM_MOVT_ABS'):
            v = thm_mov_imm(site - BASE)
            if v is None:
                continue
            op, imm = v
            slot = half.setdefault(name, {})
            if op == 4:      # MOVW -> low 16
                slot['lo'] = imm
            else:            # MOVT -> high 16
                slot['hi'] = imm
    for name, d in half.items():
        if 'lo' in d and 'hi' in d:
            addr = (d['hi'] << 16) | d['lo']
            if 0x08000000 <= addr < 0x09000000:
                abs_set.setdefault(name, addr)
    # bl 目标不带 Thumb 位，字面量带；有字面量就以字面量为准
    for name, tgt in call_set.items():
        fixed.append((name, abs_set.get(name, tgt)))
    for name, val in abs_set.items():
        if name not in call_set:
            fixed.append((name, val))
    if not fixed:
        print('no call relocs')
        return
    lines = []
    if os.path.exists(OVR):
        lines = [l for l in open(OVR, encoding='utf-8').read().splitlines() if l.strip()]
    have = {}
    for l in lines:
        f = l.split()
        if len(f) >= 2:
            have[f[0]] = int(f[1], 16)
    added = 0
    for name, tgt in fixed:
        if have.get(name) != tgt:
            have[name] = tgt
            added += 1
    with open(OVR, 'w', encoding='utf-8', newline='\n') as fp:
        for n, a in sorted(have.items()):
            fp.write('%s 0x%08X\n' % (n, a))
    print('relocs', len(fixed), 'updated', added, '->', OVR)

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
