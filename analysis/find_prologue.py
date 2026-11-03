"""Find real function starts near a scattered symbol: scan for prologues after epilogues."""
import re, subprocess, sys

ROOT = 'D:/Gba'
REF = ROOT + '/recon/fomt_cn/build/code_entities_cn.o'
OD = 'C:/ARMGNU/bin/arm-none-eabi-objdump.exe'

start = int(sys.argv[1], 16)
stop = int(sys.argv[2], 16)
out = subprocess.run([OD, '-d', '--start-address=%d' % start, '--stop-address=%d' % stop, REF],
                     capture_output=True, text=True).stdout
prev_end = True
for line in out.splitlines():
    m = re.match(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2,8}\s+)+(\S.*)$', line)
    if not m:
        continue
    addr = int(m.group(1), 16)
    t = ' '.join(m.group(2).split())
    if prev_end and (t.startswith('push') and 'lr' in t):
        print('candidate function start: 0x%05X  %s' % (addr, t))
    prev_end = (t.startswith('bx') or t.startswith('pop') and 'pc' in t)
