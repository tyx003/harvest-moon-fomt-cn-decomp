"""通用「只迁 .text」迁移器：把所有地址型字面量先用占位符替换，
   组装后按位置从 CN ROM 取真实值填回，得到字节正确的 .text .s。

用法：python migrate_obj.py <obj> [--dry]
   obj 形如 src/scene.o / asm/main.o
"""
import os, re, sys, csv, subprocess, struct

STAN = r'D:\Gba\ref\fomt'
ANA  = r'D:\Gba\analysis'
CN   = r'D:\Gba\HMCN.gba'
TMP  = os.path.join(ANA, 'tmp_mig')
CNSRC = r'D:\Gba\recon\fomt_cn\cn_src'
os.makedirs(TMP, exist_ok=True)
os.makedirs(CNSRC, exist_ok=True)

MARK = 0x0BADF00D
ADDR_RE = re.compile(r'0x0[0-9A-Fa-f]{7}')
AS = 'arm-none-eabi-as'
OBJCOPY = 'arm-none-eabi-objcopy'

cn = open(CN, 'rb').read()

def row_for(obj):
    for r in csv.DictReader(open(os.path.join(ANA, 'cn_obj_match.csv'), encoding='utf-8')):
        if r['obj'].replace('\\', '/') == obj:
            return r
    return None

def src_s(obj):
    if obj.startswith('asm/'):
        return os.path.join(STAN, obj[:-2] + '.s')
    return os.path.join(STAN, 'build', os.path.splitext(obj)[0] + '.s')

def rewrite(s_lines, patch_mode):
    out = []
    sec = 'text'
    for ln in s_lines:
        s = ln.strip()
        if s.startswith('.section'):
            name = s.split()[1] if len(s.split()) > 1 else ''
            if '.text' in name:
                sec = 'text'
                out.append('\t.text')
            elif '.rodata' in name or '.data' in name or '.debug' in name:
                sec = 'drop'
            else:
                sec = 'drop'
            continue
        if s.startswith('.text'):
            sec = 'text'; out.append(ln); continue
        if sec != 'text':
            continue
        m = re.match(r'^(\s*\.(?:word|4byte|int)\s+)(\S.*)$', ln)
        if m:
            operand = m.group(2).strip()
            is_sym = bool(re.match(r'^[A-Za-z_.]', operand))
            is_addr = bool(re.match(r'^0x0[0-9A-Fa-f]{7}$', operand))
            if is_sym or is_addr:
                out.append('%s0x%08X' % (m.group(1), MARK)); continue
        out.append(ln)
    return out

def assemble(s_path):
    o = os.path.join(TMP, 'm.o'); b = os.path.join(TMP, 'm.bin')
    r = subprocess.run([AS, '-mcpu=arm7tdmi', '-I', STAN, '-o', o, s_path],
                       capture_output=True, text=True)
    if r.returncode:
        return None, r.stderr[-500:]
    subprocess.run([OBJCOPY, '-O', 'binary', '--only-section=.text', o, b], check=True)
    return open(b, 'rb').read(), None

def migrate(obj, dry=False):
    r0 = row_for(obj)
    if not r0:
        return 'NO_ROW', 0
    us_size = int(r0['us_size'])
    cn_start = int(r0['cn_start'], 16) if r0['cn_start'] else 0
    if not cn_start:
        return 'NO_CN', 0
    sp = src_s(obj)
    if not os.path.exists(sp):
        return 'NO_SRC', 0
    mode = 'compile' if not obj.startswith('asm/') else 'asm'
    lines = open(sp, encoding='utf-8', errors='surrogateescape').read().splitlines()
    new = rewrite(lines, mode)
    tmp_s = os.path.join(TMP, 'm.s')
    open(tmp_s, 'w', encoding='utf-8', newline='\n').write('\n'.join(new) + '\n')
    text, err = assemble(tmp_s)
    if text is None:
        return 'ASM_FAIL:' + err[:120], 0
    if len(text) != us_size:
        # 尺寸对不上，照样尝试，但报告
        pass
    base = cn_start - 0x08000000
    rom = cn[base:base + len(text)]
    if len(rom) < len(text):
        return 'SHORT_ROM', 0
    # 填回
    patched = bytearray(text)
    n = 0
    for i in range(0, len(text) - 3):
        if patched[i:i+4] == struct.pack('<I', MARK):
            patched[i:i+4] = rom[i:i+4]; n += 1
    # 写最终 .s
    final = []
    sec = 'text'
    for ln in new:
        s = ln.strip()
        if s.startswith('.section'):
            continue
        if s.startswith('.text'):
            final.append(ln); continue
        m = re.match(r'^(\s*\.(?:word|4byte)\s+)0x%08X\s*$' % MARK, ln)
        final.append(ln)
    # 用字节级替换更稳：直接在 .s 里按顺序替换 MARK
    out_lines = []
    idx = 0
    payload = [ln for ln in new]
    # 重新按字节构造：把带 MARK 的行替换成对应的 ROM 值（按出现顺序）
    vals = []
    pos = 0
    for i in range(0, len(text) - 3):
        if text[i:i+4] == struct.pack('<I', MARK):
            vals.append(struct.unpack('<I', rom[i:i+4])[0])
    vi = 0
    for ln in payload:
        m = re.match(r'^(\s*\.(?:word|4byte)\s+)0x%08X\s*$' % MARK, ln)
        if m and vi < len(vals):
            out_lines.append('%s0x%08X' % (m.group(1), vals[vi])); vi += 1
        else:
            out_lines.append(ln)
    if vi != len(vals):
        return 'MARK_MISMATCH %d/%d' % (vi, len(vals)), 0
    name = os.path.splitext(os.path.basename(obj))[0]
    out_s = os.path.join(CNSRC, name + '_cn.s')
    if not dry:
        open(out_s, 'w', encoding='utf-8', newline='\n').write('\n'.join(out_lines) + '\n')
    # 残余差异
    resid = sum(1 for a, b in zip(patched, rom) if a != b)
    return 'OK', resid

if __name__ == '__main__':
    obj = sys.argv[1]
    dry = '--dry' in sys.argv
    st, resid = migrate(obj, dry)
    print('%-32s %-24s residual=%d' % (obj, st, resid))
