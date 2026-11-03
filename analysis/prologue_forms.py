"""Count prologue/epilogue forms inside an address range."""
import re, subprocess, sys, collections

REF = 'D:/Gba/recon/fomt_cn/build/code_entities_cn.o'
OD = 'C:/ARMGNU/bin/arm-none-eabi-objdump.exe'
lo, hi = int(sys.argv[1], 16), int(sys.argv[2], 16)
out = subprocess.run([OD, '-d', '--start-address=%d' % lo, '--stop-address=%d' % hi, REF],
                     capture_output=True, text=True).stdout
pushes = collections.Counter()
rets = 0
n = 0
for line in out.splitlines():
    m = re.match(r'^\s*[0-9a-f]+:\s+(?:[0-9a-f]{2,8}\s+)+(\S.*)$', line)
    if not m:
        continue
    t = ' '.join(m.group(1).split())
    n += 1
    if t.startswith('push'):
        pushes[t.split('{')[1].split('}')[0].strip()] += 1
    if t.startswith('bx') or (t.startswith('pop') and 'pc' in t):
        rets += 1
print('insns', n, 'returns', rets)
for k, v in pushes.most_common(6):
    print('  push {%s} x%d' % (k, v))
