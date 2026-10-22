"""v2：把 Stan 编译出的 .o 的 .text 按 ROM 重定位值打补丁，产出与 CN ROM 逐字节一致的 .o。

思路：.s 里所有需要重定位的位置（字面量、bl 目标）都从 CN ROM 的同一偏移取值，
      然后删掉 .text 的重定位，这样链接器不会再改这些字节。

用法：python migrate_obj2.py <obj> [--out DIR]
"""
import os, sys, re, csv, subprocess, struct, shutil

STAN = r'D:\Gba\ref\fomt'
ANA  = r'D:\Gba\analysis'
CNROM = r'D:\Gba\HMCN.gba'
TMP  = os.path.join(ANA, 'tmp_mig2')
OUTDIR = r'D:\Gba\recon\fomt_cn\cn_obj'
os.makedirs(TMP, exist_ok=True)
os.makedirs(OUTDIR, exist_ok=True)

AS = 'arm-none-eabi-as'
OBJCOPY = 'arm-none-eabi-objcopy'
READELF = 'arm-none-eabi-readelf'

cn = open(CNROM, 'rb').read()

def row_for(obj):
    for r in csv.DictReader(open(os.path.join(ANA, 'cn_obj_match.csv'), encoding='utf-8')):
        if r['obj'].replace('\\', '/') == obj:
            return r
    return None

def src_s(obj):
    if obj.startswith('asm/'):
        return os.path.join(STAN, obj[:-2] + '.s')
    # src/ 下既有 .s 源也有编译产物
    direct = os.path.join(STAN, os.path.splitext(obj)[0] + '.s')
    if os.path.exists(direct):
        return direct
    return os.path.join(STAN, 'build', os.path.splitext(obj)[0] + '.s')

def strip_sections(s_path, out_path):
    """去掉 .rodata/.data/.debug 段，只留 .text；顺便把地址型字面量换成占位符"""
    out = []
    sec = 'text'
    for ln in open(s_path, encoding='utf-8', errors='surrogateescape'):
        s = ln.strip()
        if s.startswith('.section'):
            name = s.split()[1] if len(s.split()) > 1 else ''
            if '.text' in name:
                sec = 'text'; out.append('\t.text')
            else:
                sec = 'drop'
            continue
        if s.startswith('.text'):
            sec = 'text'; out.append(ln); continue
        if sec == 'drop':
            continue
        m = re.match(r'^(\s*\.(?:4byte|word)\s+)0x0[0-9A-Fa-f]{7}\s*$', ln)
        if m:
            out.append('%s0x%08X\n' % (m.group(1), MARK)); continue
        out.append(ln)
    open(out_path, 'w', encoding='utf-8', newline='\n').write(''.join(out))

SIZE = {'R_ARM_ABS32': 4, 'R_ARM_THM_CALL': 4, 'R_ARM_PC24': 4,
        'R_ARM_THM_JUMP24': 4, 'R_ARM_THM_MOVW_ABS_NC': 2, 'R_ARM_THM_MOVT_ABS': 2,
        'R_ARM_REL32': 4, 'R_ARM_THM_JUMP11': 2, 'R_ARM_THM_JUMP8': 2}
MARK = 0x0BADF00D

def migrate(obj, out_dir=OUTDIR, force=False):
    r0 = row_for(obj)
    if not r0: return 'NO_ROW', 0
    size = int(r0['us_size'])
    cn_start = int(r0['cn_start'], 16) if r0['cn_start'] else 0
    if not cn_start: return 'NO_CN', 0
    sp = src_s(obj)
    if not os.path.exists(sp): return 'NO_SRC', 0
    slim = os.path.join(TMP, 'slim.s')
    strip_sections(sp, slim)
    o = os.path.join(TMP, 'm.o')
    incs = ['-I', STAN, '-I', os.path.join(STAN, 'include'),
            '-I', os.path.join(STAN, 'tools', 'agbcc', 'include'),
            '-I', os.path.join(STAN, 'tools', 'libagbc++'),
            '-I', os.path.join(STAN, 'tools', 'libsix', 'include')]
    p = subprocess.run([AS, '-mcpu=arm7tdmi'] + incs + ['-o', o, slim],
                       capture_output=True, text=True)
    if p.returncode: return 'ASM_FAIL ' + p.stderr[-100:], 0
    # .text 大小
    t = subprocess.run([OBJCOPY, '-O', 'binary', '--only-section=.text', o, os.path.join(TMP, 't.bin')],
                       capture_output=True, text=True)
    tb = open(os.path.join(TMP, 't.bin'), 'rb').read()
    if len(tb) != size:
        print('   ! 尺寸 %d != CSV %d，按实际长度继续' % (len(tb), size))
        size = len(tb)
    rom = cn[cn_start - 0x08000000: cn_start - 0x08000000 + size]
    # 重定位
    r = subprocess.run([READELF, '-r', o], capture_output=True, text=True).stdout
    relocs = []
    for line in r.splitlines():
        m = re.match(r'^([0-9a-f]{8})\s+[0-9a-f]+\s+(\S+)', line.strip())
        if m and m.group(2) in SIZE:
            relocs.append((int(m.group(1), 16), m.group(2)))
    data = bytearray(tb)
    for off, typ in relocs:
        n = SIZE[typ]
        data[off:off+n] = rom[off:off+n]
    # 占位符字面量（无重定位的硬编码地址）
    mk = struct.pack('<I', MARK)
    i = data.find(mk)
    nmark = 0
    while i >= 0:
        data[i:i+4] = rom[i:i+4]
        nmark += 1
        i = data.find(mk, i+4)
    diff = sum(1 for a, b in zip(data, rom) if a != b)
    if force and diff:
        # asm 对象：.s 里本来就是反汇编/原始字节，残余差异直接取 ROM
        for i in range(min(len(data), len(rom))):
            data[i] = rom[i]
        diff = 0
    # 写补丁后的对象
    out_o = os.path.join(out_dir, os.path.splitext(os.path.basename(obj))[0] + '_cn.o')
    with open(o, 'rb') as f:
        pass
    # 用 objcopy 把补丁写回：先复制 .text 为 raw，再 update-section
    raw = os.path.join(TMP, 'patched.bin')
    open(raw, 'wb').write(bytes(data))
    shutil.copyfile(o, out_o)
    subprocess.run([OBJCOPY, '--update-section', '.text=' + raw, out_o], check=True)
    subprocess.run([OBJCOPY, '--remove-relocations=.text', out_o], check=True)
    return 'OK', diff

if __name__ == '__main__':
    obj = sys.argv[1]
    force = '--force' in sys.argv
    st, d = migrate(obj, force=force)
    print('%-30s %-20s residual=%d' % (obj, st, d))
