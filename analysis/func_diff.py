import subprocess, re, difflib, sys, os

base = 0x0800D888
rom = r'D:\Gba\analysis\tmp_mig2\f_rom.bin'
our = r'D:\Gba\analysis\tmp_mig2\f_our.bin'

def dis(p):
    out = subprocess.run(['arm-none-eabi-objdump', '-D', '-b', 'binary', '-m', 'armv4t',
                          '-M', 'force-thumb', '--adjust-vma=0x%X' % base,
                          '--start-address=0x%X' % base, p],
                         capture_output=True, text=True).stdout
    ins = []
    for line in out.splitlines():
        m = re.match(r'\s+([0-9a-f]+):\t([0-9a-f]{4})\s+(\S.*)$', line)
        if m:
            ins.append(m.group(3).split('@')[0].strip())
    return ins

a = dis(rom)   # CN
b = dis(our)   # USA-compiled
sm = difflib.SequenceMatcher(None, b, a, autojunk=False)
for tag, i1, i2, j1, j2 in sm.get_opcodes():
    if tag == 'equal':
        continue
    print('--- %s  ours[%d:%d] rom[%d:%d]' % (tag, i1, i2, j1, j2))
    for x in b[i1:i2]:
        print('   -  ' + x)
    for x in a[j1:j2]:
        print('   +  ' + x)
print('ratio %.3f' % sm.ratio())
