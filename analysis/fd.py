import subprocess, re, difflib, sys

rom_f, our_f, base_s = sys.argv[1], sys.argv[2], sys.argv[3]
base = int(base_s, 0)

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

a = dis(rom_f)   # CN
b = dis(our_f)   # ours
sm = difflib.SequenceMatcher(None, [x[1] for x in b], [x[1] for x in a], autojunk=False)
for tag, i1, i2, j1, j2 in sm.get_opcodes():
    if tag == 'equal':
        continue
    print('--- %s' % tag)
    for ad, x in b[i1:i2]:
        print('   -  %05X  %s' % (ad, x))
    for ad, x in a[j1:j2]:
        print('   +  %05X  %s' % (ad, x))
print('ratio %.3f  (ours %d insn / rom %d insn)' % (sm.ratio(), len(b), len(a)))
