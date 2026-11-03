"""Real function sizes from the CN disassembly source (every 'NAME: @ 0xADDR' is a start)."""
import io, re

ROOT = 'D:/Gba'
S = ROOT + '/recon/fomt_cn/cn_src/code_entities_cn.s'
BASE_US = 0x0801FDF4       # object base (CN)
starts = []
for line in io.open(S, encoding='utf-8', errors='replace').read().split('\n'):
    m = re.match(r'^([A-Za-z_.$][\w.$]*):\s*@\s*0x([0-9A-Fa-f]{8})', line)
    if m:
        starts.append((int(m.group(2), 16), m.group(1)))
starts.sort()
print('function starts in .s:', len(starts))
rows = []
for i, (addr, name) in enumerate(starts):
    end = starts[i + 1][0] if i + 1 < len(starts) else addr
    rows.append((end - addr, addr - BASE_US, name))
rows.sort(reverse=True)
total = sum(r[0] for r in rows)
print('total bytes covered:', total)
for size, off, name in rows[:20]:
    print('  %-24s us=0x%06X  %6d bytes' % (name, off, size))
