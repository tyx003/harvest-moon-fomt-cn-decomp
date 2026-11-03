"""Map function starts (prologue after a recent epilogue), marking symbol gaps."""
import re, subprocess, sys

ROOT = 'D:/Gba'
BIN = ROOT + '/analysis/tmp_mig2/reftext2.bin'
REF = ROOT + '/recon/fomt_cn/build/code_entities_cn.o'
OD = 'C:/ARMGNU/bin/arm-none-eabi-objdump.exe'
NM = 'C:/ARMGNU/bin/arm-none-eabi-nm.exe'

syms = {}
for line in subprocess.run([NM, '--defined-only', REF], capture_output=True, text=True).stdout.splitlines():
    p = line.split()
    if len(p) == 3:
        syms[int(p[0], 16)] = p[2]

lo = int(sys.argv[1], 16) if len(sys.argv) > 1 else 0
hi = int(sys.argv[2], 16) if len(sys.argv) > 2 else 0x1207C

out = subprocess.run([OD, '-D', '-b', 'binary', '-m', 'armv4t', '-M', 'force-thumb',
                      '--start-address=%d' % lo, '--stop-address=%d' % hi, BIN],
                     capture_output=True, text=True).stdout
ins = []
for line in out.splitlines():
    m = re.match(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2,8}\s+)+(\S.*)$', line)
    if m:
        ins.append((int(m.group(1), 16), ' '.join(m.group(2).split())))

starts = []
for i, (addr, t) in enumerate(ins):
    if not (t.startswith('push') and 'lr' in t):
        continue
    recent = [x[1] for x in ins[max(0, i - 16):i]]
    if any(x.startswith('bx') or (x.startswith('pop') and 'pc' in x) or (x.startswith('mov') and ' pc' in x) for x in recent):
        starts.append(addr)
# also include every known symbol as a start
alls = sorted(set(starts) | set(syms))
print('%-8s %-6s %-24s %s' % ('offset', 'size', 'symbol', 'prologue'))
for i, a in enumerate(alls):
    b = alls[i + 1] if i + 1 < len(alls) else hi
    if not (lo <= a < hi):
        continue
    name = syms.get(a)
    pro = ''
    for ad, t in ins:
        if ad == a:
            pro = t
            break
    print('0x%05X  %5d  %-24s %s' % (a, b - a, name or '<unnamed>', pro))
