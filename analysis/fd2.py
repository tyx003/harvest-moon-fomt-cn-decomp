import subprocess, re, difflib, sys

rom_f, our_f = sys.argv[1], sys.argv[2]
base = int(sys.argv[3], 0)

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
blocks = [op for op in sm.get_opcodes() if op[0] != 'equal']
print('total insn ours=%d rom=%d  diff blocks=%d  ratio=%.3f' % (len(b), len(a), len(blocks), sm.ratio()))
tot_del = tot_ins = 0
for tag, i1, i2, j1, j2 in blocks:
    tot_del += i2 - i1
    tot_ins += j2 - j1
print('ours-only insn %d, rom-only insn %d' % (tot_del, tot_ins))
for k, (tag, i1, i2, j1, j2) in enumerate(blocks[:12]):
    print('--- #%d %s  ours[%d:%d] rom[%d:%d]' % (k, tag, i1, i2, j1, j2))
    for ad, x in b[i1:i2][:6]:
        print('   -  %05X %s' % (ad, x))
    for ad, x in a[j1:j2][:8]:
        print('   +  %05X %s' % (ad, x))
