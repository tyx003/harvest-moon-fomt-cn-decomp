import subprocess, re, difflib, sys

rom_f = r'D:\Gba\analysis\tmp_mig2\fm_rom.bin'
our_f = r'D:\Gba\analysis\tmp_mig2\fm_our.bin'
base = 0x08009F94

def dis(p):
    out = subprocess.run(['arm-none-eabi-objdump', '-D', '-b', 'binary', '-m', 'armv4t',
                          '-M', 'force-thumb', '--adjust-vma=0x%X' % base,
                          '--start-address=0x%X' % base, p],
                         capture_output=True, text=True).stdout
    ins = []
    for line in out.splitlines():
        m = re.match(r'\s+([0-9a-f]+):\t([0-9a-f]{4})\s+(\S.*)$', line)
        if m:
            ins.append((int(m.group(1), 16), m.group(3).split('@')[0].strip()))
    return ins

a = dis(rom_f)
b = dis(our_f)
sm = difflib.SequenceMatcher(None, [x[1] for x in b], [x[1] for x in a], autojunk=False)
blocks = []
for tag, i1, i2, j1, j2 in sm.get_opcodes():
    if tag == 'equal':
        continue
    laddr = b[i1][0] if i1 < len(b) else (b[-1][0] if b else 0)
    blocks.append((laddr, i2 - i1, j2 - j1))
print('diff blocks:', len(blocks))
tot_ours = sum(x[1] for x in blocks)
tot_rom = sum(x[2] for x in blocks)
print('ours-only insn %d, rom-only insn %d' % (tot_ours, tot_rom))
# 按地址聚类
blockaddr = []
prev = None
for addr, n1, n2 in blocks:
    if prev is None or addr - prev > 0x40:
        blockaddr.append([addr, addr])
    else:
        blockaddr[-1][1] = addr
    prev = addr
print('clusters:', len(blockaddr))
for a0, a1 in blockaddr:
    print('   0x%05X .. 0x%05X' % (a0, a1))
