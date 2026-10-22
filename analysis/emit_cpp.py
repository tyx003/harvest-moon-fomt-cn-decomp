import json, re, struct, glob, os
import capstone

ROM = r'D:\Gba\HMCN.gba'
OUT = r'D:\Gba\analysis\fomt_cn_code.cpp'
d = open(ROM, 'rb').read()
N = len(d)
BASE = 0x08000000
CODE_END = 0x080F0000

md_t = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_THUMB)
md_a = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_ARM)

def u16(o): return d[o] | (d[o+1] << 8)

raw = json.load(open(r'D:\Gba\analysis\match.json'))
FUNC_RE = re.compile(r'^([A-Za-z_][\w]*):\s*@\s*0x([0-9A-Fa-f]{8})')
file_by_stan = {}
for fn in glob.glob(r'D:\Gba\ref\fomt\asm\*.s'):
    for line in open(fn, encoding='utf-8', errors='ignore'):
        m = FUNC_RE.match(line.strip())
        if m:
            file_by_stan[int(m.group(2), 16)] = os.path.basename(fn)

our2stan = {}
for a, b, sc, name in raw:
    if b is not None:
        our2stan[b - BASE] = (a, name)

def boundary(o):
    if o == 0: return True
    h = u16(o-2)
    if h in (0x0000, 0x46C0): return True
    if 0xBC00 <= h <= 0xBDFF: return True
    if h == 0x4770: return True
    if 0xB400 <= h <= 0xB5FF and (h & 0x0100): return True
    if (h & 0xF800) == 0xE000: return True
    return False

starts = {0xC0, 0x18C}
for off in our2stan:
    starts.add(off)
for o in range(0, CODE_END - BASE, 2):
    h = u16(o)
    if 0xB400 <= h <= 0xB5FF and (h & 0x0100) and boundary(o):
        starts.add(o)
starts = sorted(o for o in starts if 0 <= o < CODE_END - BASE)

def build(s, limit, md):
    vis = {}; data = set()
    if s == 0xC0:  # crt0: not a normal function, linear sweep
        for a in range(s, min(limit, 0x154), 4):
            ins = next(md.disasm(d[a:a+4], BASE + a), None)
            if ins: vis[a] = ins
        return vis, data
    work = [s]
    while work:
        a = work.pop()
        if a in vis or a in data or a < s or a >= limit:
            continue
        ins = next(md.disasm(d[a:a+4], BASE + a), None)
        if ins is None:
            continue
        vis[a] = ins
        nxt = a + ins.size
        mn, ops = ins.mnemonic, ins.op_str
        if mn.startswith('ldr') and re.match(r'^r\d+, \[pc, #', ops):
            imm = int(ops.split('#')[1].rstrip(']'), 0)
            lit = ((a + 4) & ~3) + imm
            if lit + 4 <= limit:
                data.add(lit)
        if mn == 'pop' and 'pc' in ops:
            pass
        elif mn.startswith('ldm') and 'pc' in ops:
            pass
        elif mn in ('bx', 'blx') and ops.startswith('r'):
            pass
        elif mn == 'b':
            try:
                t = int(ops.lstrip('#'), 16) - BASE
                if s <= t < limit: work.append(t)
            except ValueError:
                pass
        elif mn.startswith('b') and mn not in ('bl', 'bx', 'blx', 'bkpt'):
            try:
                t = int(ops.lstrip('#'), 16) - BASE
                if s <= t < limit: work.append(t)
            except ValueError:
                pass
            work.append(nxt)
        else:
            work.append(nxt)
    return vis, data

funcs = []
for i, s in enumerate(starts):
    limit = starts[i+1] if i + 1 < len(starts) else CODE_END - BASE
    md = md_a if s < 0x18C else md_t
    vis, data = build(s, limit, md)
    if not vis:
        continue
    end = max(a + vis[a].size for a in vis)
    funcs.append((s, end, vis, data, md, limit))

def cname_for(off):
    st = our2stan.get(off)
    if st and not st[1].startswith('func_'):
        return st[1]
    return 'sub_%08X' % (BASE + off)

names = {s: cname_for(s) for s, *_ in funcs}

def branch_target(mn, ops):
    ok = (mn == 'b' or mn == 'bl' or (mn.startswith('b') and mn not in ('bl', 'bx', 'blx', 'bkpt')))
    if not ok:
        return None
    m = re.match(r'^#?(0x[0-9a-f]+)$', ops)
    return int(m.group(1), 16) if m else None

out = []
w = out.append
w('// =====================================================================')
w('//  Harvest Moon: Friends of Mineral Town (CN)  -  code skeleton')
w('//  source ROM : HMCN.gba (A4NJ, 8 MiB)')
w('//  range      : 0x08000000 - 0x%08X' % CODE_END)
w('//  generated  : per-function recursive disassembly (Capstone 5)')
w('//  note       : every instruction is emitted as a comment; bodies are stubs')
w('// =====================================================================')
w('')
w('#include <stdint.h>')
w('')
w('// ---------------------------------------------------------------------')
w('//  function table')
w('// ---------------------------------------------------------------------')
w('//  our addr    Stan addr   size   name')
for s, end, vis, data, md, limit in funcs:
    st = our2stan.get(s)
    w('//  %08X  %s  %6d  %s' % (BASE + s, ('%08X' % st[0]) if st else '--------', end - s, st[1] if st else '-'))
w('')

for s, end, vis, data, md, limit in funcs:
    addrs = sorted(vis)
    st = our2stan.get(s)
    if st:
        src = file_by_stan.get(st[0], '?')
        comment = 'Stan: %s  @ %08X  (%s)' % (st[1], st[0], src)
    else:
        comment = 'no Stan match'
    w('// ---------------------------------------------------------------------')
    w('// 0x%08X - 0x%08X  (%d bytes, %d ins)  %s' % (BASE + s, BASE + end, end - s, len(addrs), comment))
    w('// ---------------------------------------------------------------------')
    w('static void %s(void)' % names[s])
    w('{')

    labels = set()
    for a in addrs:
        t = branch_target(vis[a].mnemonic, vis[a].op_str)
        if t is not None and s <= t - BASE < limit:
            labels.add(t - BASE)

    cur = s
    for a in addrs:
        if a > cur:
            for g in range(cur, a, 4):
                if g + 4 <= a:
                    w('    // %08X: .word  0x%08X' % (BASE + g, struct.unpack_from('<I', d, g)[0]))
                else:
                    w('    // %08X: .byte  0x%02X' % (BASE + g, d[g]))
        if a in labels:
            w('.L%08X:' % (BASE + a))
        ins = vis[a]
        ops = ins.op_str
        t = branch_target(ins.mnemonic, ops)
        if t is not None:
            toff = t - BASE
            if s <= toff < limit:
                ops = '.L%08X' % t
            elif toff in names:
                ops = names[toff]
            else:
                ops = 'sub_%08X' % t
        w('    // %08X: %-8s %s' % (BASE + a, ins.mnemonic, ops))
        cur = a + ins.size
    g = (cur + 3) & ~3
    while g + 4 <= limit:
        v = struct.unpack_from('<I', d, g)[0]
        if v not in (0, 0xFFFFFFFF):
            w('    // %08X: .word  0x%08X' % (BASE + g, v))
        g += 4
    w('}')
    w('')

open(OUT, 'w', encoding='utf-8', newline='\n').write('\n'.join(out))
print('wrote', OUT, len(out), 'lines', len(funcs), 'funcs')
start = 0
for i, line in enumerate(out):
    if line.startswith('// 0x080000C0'):
        start = i - 2; break
print('\n'.join(out[start:start+150]))
