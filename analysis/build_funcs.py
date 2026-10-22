import json, re, struct, sys
import capstone

ROM = r'D:\Gba\HMCN.gba'
d = open(ROM, 'rb').read()
N = len(d)
BASE = 0x08000000
CODE_END = 0x080F0000
CODE_START = 0x080000C0

md_t = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_THUMB)
md_a = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_ARM)
for md in (md_t, md_a):
    md.detail = False

def u16(o): return d[o] | (d[o+1] << 8)

# matched map: stan addr -> our addr
raw = json.load(open(r'D:\Gba\analysis\match.json'))
stan2our = {}
for a, b, sc, name in raw:
    if b is not None:
        stan2our[a] = (b, name)

# prologue detection
def boundary(o):
    if o == 0: return True
    h = u16(o-2)
    if h in (0x0000, 0x46C0): return True
    if 0xBC00 <= h <= 0xBDFF: return True
    if h == 0x4770: return True
    if 0xB400 <= h <= 0xB5FF and (h & 0x0100): return True
    if (h & 0xF800) == 0xE000: return True
    return False

starts = set()
starts.add(0xC0); starts.add(0x18C)
for a, (b, name) in stan2our.items():
    starts.add(b - BASE)
for o in range(0, CODE_END - BASE, 2):
    h = u16(o)
    if 0xB400 <= h <= 0xB5FF and (h & 0x0100) and boundary(o):
        starts.add(o)
starts = sorted(o for o in starts if 0 <= o < CODE_END - BASE)
print('starts', len(starts))

# recursive disassembly per function
funcs = []
for i, s in enumerate(starts):
    limit = starts[i+1] if i+1 < len(starts) else CODE_END - BASE
    mode = 'arm' if s < 0x18C else 'thumb'
    md = md_a if mode == 'arm' else md_t
    vis = {}
    data = set()
    work = [s]
    while work:
        a = work.pop()
        if a in vis or a in data or a < s or a >= limit:
            continue
        off = a
        ins = None
        for cand in md.disasm(d[off:off+4], BASE+a):
            ins = cand
            break
        if ins is None:
            continue
        vis[a] = ins
        size = ins.size
        mn = ins.mnemonic
        ops = ins.op_str
        nxt = a + size
        # literal load
        m = re.match(r'^(r\d+), \[pc, #(0x[0-9a-f]+|\d+)\]$', ops)
        if mn.startswith('ldr') and m:
            imm = int(m.group(2), 16) if m.group(2).startswith('0x') else int(m.group(2))
            lit = ((a + 4) & ~3) + imm
            if lit + 4 <= limit:
                data.add(lit)
        # control flow
        stop = False
        if mn in ('pop',) and 'pc' in ops:
            stop = True
        elif mn.startswith('ldm') and 'pc' in ops:
            stop = True
        elif mn in ('bx', 'blx') and ops.startswith('r'):
            stop = True
        elif mn == 'b':
            m = re.match(r'#?(0x[0-9a-f]+)$', ops)
            if m:
                t = int(m.group(1), 16) - BASE
                if s <= t < limit: work.append(t)
            stop = True
        elif mn.startswith('b') and mn not in ('bl', 'bx', 'blx', 'bkpt'):
            m = re.match(r'#?(0x[0-9a-f]+)$', ops)
            if m:
                t = int(m.group(1), 16) - BASE
                if s <= t < limit: work.append(t)
            work.append(nxt)
        else:
            work.append(nxt)
        if stop:
            continue
    if not vis:
        continue
    lo = min(vis); hi = max(a + vis[a].size for a in vis)
    funcs.append(dict(start=s, end=hi, mode=mode, ins=vis, data=data))

print('funcs', len(funcs))
cov = sum(len(f['ins']) for f in funcs)
print('instructions', cov)
json.dump([{ 'start': f['start'], 'end': f['end'], 'mode': f['mode'],
             'n': len(f['ins']), 'name': stan2our.get(f['start']+BASE, (None,None))[1]} for f in funcs],
          open(r'D:\Gba\analysis\funcs.json','w'))
