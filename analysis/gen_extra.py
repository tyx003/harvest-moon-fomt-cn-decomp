import re, struct, os
import capstone

ROM = r'D:\Gba\HMCN.gba'
OUTDIR = r'D:\Gba\recon\asm'
d = open(ROM, 'rb').read()
N = len(d)
BASE = 0x08000000
os.makedirs(OUTDIR, exist_ok=True)

md_t = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_THUMB)
md_a = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_ARM)

def gen_linear(name, rom_off, size, run_addr, mode, header):
    md = md_t if mode == 'thumb' else md_a
    out = []
    out.append('@ ' + '=' * 60)
    for line in header:
        out.append('@  ' + line)
    out.append('@ ' + '=' * 60)
    out.append('')
    out.append('\t.syntax unified')
    out.append('\t.%s' % mode)
    out.append('\t.section .text')
    out.append('')
    out.append('func_%08X:' % run_addr)
    out.append('\t.global func_%08X' % run_addr)
    out.append('\t.type func_%08X, %%function' % run_addr)
    a = rom_off
    end = rom_off + size
    while a < end:
        ins = next(md.disasm(d[a:a+4], run_addr + (a - rom_off)), None)
        if ins is None:
            out.append('\t.byte\t0x%02X' % d[a]); a += 1; continue
        ops = ins.op_str
        m = re.match(r'^#?(0x[0-9a-f]+)$', ops)
        if ins.mnemonic.startswith('b') and m:
            t = int(m.group(1), 16)
            if run_addr <= t < run_addr + size:
                ops = 'loc_%08X' % t
            else:
                ops = 'func_%08X' % t
        out.append('\t%s\t%s' % (ins.mnemonic, ops))
        a += ins.size
    out.append('\t.size func_%08X, .-func_%08X' % (run_addr, run_addr))
    out.append('')
    open(os.path.join(OUTDIR, name), 'w', encoding='utf-8', newline='\n').write('\n'.join(out))
    print('wrote', name, len(out))

# IWRAM image: stored at ROM 0x77F610, runs at 0x03000490
gen_linear('code_iwram.s', 0x77F610, 0x848, 0x03000490, 'thumb', [
    'IWRAM resident code image (interrupt / VBlank handlers etc.)',
    'ROM offset : 0x0877F610  (file 0x77F610)',
    'load addr  : 0x03000490, size 0x848',
    'loaded by  : crt0 DMA (see func_080000C0)',
])

# boot splash loader appended by the CN patch
gen_linear('code_bootpatch.s', 0x7800BC, 0x4C, 0x087800BC, 'arm', [
    'CN patch boot splash loader (Mode 3)',
    'ROM offset : 0x087800BC (file 0x7800BC)',
    'sets DISPCNT=0x0403, copies 0x12C00 bytes',
    '  from 0x08780120 to VRAM 0x06000000,',
    'then waits for key and branches to 0x080000C0',
])

# ---------------- event scripts ----------------
scr = []
for i in range(N - 12):
    if d[i:i+4] == b'RIFF' and d[i+8:i+12] == b'SCR ':
        size = struct.unpack_from('<I', d, i+4)[0]
        scr.append((i, size))
scr.sort()
print('scripts', len(scr), hex(scr[0][0]), hex(scr[-1][0]+scr[-1][1]))

out = []
w = out.append
w('@ ============================================================')
w('@  Event scripts (RIFF "SCR ")')
w('@  file offsets : 0x%06X - 0x%06X' % (scr[0][0], scr[-1][0] + scr[-1][1]))
w('@  count        : %d' % len(scr))
w('@  format       : RIFF/SCR: CODE + JUMP + STR  (see FOMT-DOC)')
w('@  note         : text is in STR; encoding is SJIS-like but the CN')
w('@                 patch remaps glyphs, so it is kept as raw bytes.')
w('@ ============================================================')
w('')
w('\t.section .rodata')
w('')
for idx, (off, size) in enumerate(scr):
    w('@ script %04d  ROM 0x%08X  size 0x%X' % (idx, BASE + off, size))
    w('evt_%04d:' % idx)
    w('\t.incbin "HMCN.gba", 0x%X, 0x%X' % (off, size))
    w('')
open(os.path.join(OUTDIR, 'event.s'), 'w', encoding='utf-8', newline='\n').write('\n'.join(out))
print('wrote event.s', len(out))
