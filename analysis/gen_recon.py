import json, re, struct, os
import capstone

ROM = r'D:\Gba\HMCN.gba'
OUTDIR = r'D:\Gba\recon\asm'
d = open(ROM, 'rb').read()
N = len(d)
BASE = 0x08000000
CODE_START = 0xC0
CODE_END = 0xE7A40          # rodata (init_array) 起点

os.makedirs(OUTDIR, exist_ok=True)

md_t = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_THUMB)
md_a = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_ARM)

def u16(o): return d[o] | (d[o+1] << 8)

raw = json.load(open(r'D:\Gba\analysis\match.json'))
stan_by_our = {}
for a, b, sc, name in raw:
    if b is not None:
        stan_by_our[b - BASE] = (a, name)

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
for off in stan_by_our:
    if off < CODE_END: starts.add(off)
for o in range(0xC0, CODE_END - 1, 2):
    h = u16(o)
    if 0xB400 <= h <= 0xB5FF and (h & 0x0100) and boundary(o):
        starts.add(o)
starts = sorted(o for o in starts if CODE_START <= o < CODE_END)
print('starts', len(starts))

def build(s, limit, md):
    vis = {}; data = set()
    if s == 0xC0:
        for a in range(s, min(limit, 0x154), 4):
            ins = next(md.disasm(d[a:a+4], BASE + a), None)
            if ins: vis[a] = ins
        return vis, data
    work = [s]
    while work:
        a = work.pop()
        if a in vis or a in data or a < s or a >= limit: continue
        ins = next(md.disasm(d[a:a+4], BASE + a), None)
        if ins is None: continue
        vis[a] = ins
        nxt = a + ins.size
        mn, ops = ins.mnemonic, ins.op_str
        if mn.startswith('ldr') and re.match(r'^r\d+, \[pc, #', ops):
            imm = int(ops.split('#')[1].rstrip(']'), 0)
            lit = ((a + 4) & ~3) + imm
            if lit + 4 <= limit: data.add(lit)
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
            except ValueError: pass
        elif mn.startswith('b') and mn not in ('bl','bx','blx','bkpt'):
            try:
                t = int(ops.lstrip('#'), 16) - BASE
                if s <= t < limit: work.append(t)
            except ValueError: pass
            work.append(nxt)
        else:
            work.append(nxt)
    return vis, data

funcs = []
for i, s in enumerate(starts):
    limit = starts[i+1] if i + 1 < len(starts) else CODE_END
    md = md_a if s < 0x18C else md_t
    vis, data = build(s, limit, md)
    if not vis: continue
    end = max(a + vis[a].size for a in vis)
    refs = []
    for a in sorted(vis):
        ins = vis[a]
        if ins.mnemonic.startswith('ldr') and '[pc' in ins.op_str:
            m = re.search(r'\[pc, #(0x[0-9a-f]+|\d+)\]', ins.op_str)
            if m:
                imm = int(m.group(1), 0)
                lit = ((a + 4) & ~3) + imm
                if lit + 4 <= N:
                    v = struct.unpack_from('<I', d, lit)[0]
                    if 0x08000000 <= v < 0x08000000 + N:
                        refs.append(v)
    funcs.append(dict(start=s, end=end, limit=limit, mode=('arm' if s < 0x18C else 'thumb'),
                      vis=vis, data=data, refs=sorted(set(refs))))

print('funcs', len(funcs))

CHUNK = 0x10000
chunks = {}
for f in funcs:
    chunks.setdefault((f['start'] // CHUNK) * CHUNK, []).append(f)

def sext(name, val):
    return val

def fmt_ins(ins, f, labels):
    mn = ins.mnemonic
    ops = ins.op_str
    t = None
    if mn == 'b' or mn == 'bl' or (mn.startswith('b') and mn not in ('bl','bx','blx','bkpt')):
        m = re.match(r'^#?(0x[0-9a-f]+)$', ops)
        if m:
            t = int(m.group(1), 16)
    if t is not None:
        toff = t - BASE
        if f['start'] <= toff < f['end']:
            ops = '.L%08X' % t
        else:
            ops = 'func_%08X' % t
    return '\t%s\t%s' % (mn, ops)

for base, fl in sorted(chunks.items()):
    fn = os.path.join(OUTDIR, 'code_%08X.s' % (BASE + base))
    out = []
    w = out.append
    w('@ ============================================================')
    w('@  Harvest Moon - Mineral Town (CN)   code reconstruction')
    w('@  ROM range : 0x%08X - 0x%08X' % (BASE + base, BASE + min(base + CHUNK, CODE_END)))
    w('@  file offset: 0x%06X - 0x%06X' % (base, min(base + CHUNK, CODE_END)))
    w('@  functions : %d' % len(fl))
    w('@  note: labels are named after the *our* ROM address.')
    w('@        "refs:" lists absolute ROM pointers used by the function.')
    w('@ ============================================================')
    w('')
    w('\t.syntax unified')
    w('')
    for f in fl:
        s = f['start']
        stan = stan_by_our.get(s)
        name = 'func_%08X' % (BASE + s)
        out.append('@ ------------------------------------------------------------')
        extra = ('  [Stan: %s @ %08X]' % (stan[1], stan[0])) if stan else ''
        out.append('@ %s  @ ROM 0x%06X  (%d bytes, %d ins)%s' % (name, s, f['end'] - s, len(f['vis']), extra))
        if f['refs']:
            rs = ', '.join('0x%08X' % r for r in f['refs'][:8])
            more = '' if len(f['refs']) <= 8 else ' ...'
            out.append('@   refs: %s%s' % (rs, more))
        out.append('@ ------------------------------------------------------------')
        out.append('\t.%s' % f['mode'])
        if f['mode'] == 'thumb':
            out.append('\t.thumb_func')
        out.append('\t.global %s' % name)
        out.append('\t.type %s, %%function' % name)
        out.append('%s:' % name)
        labels = set()
        for a in sorted(f['vis']):
            ins = f['vis'][a]
            m = re.match(r'^#?(0x[0-9a-f]+)$', ins.op_str)
            if ins.mnemonic.startswith('b') and m:
                t = int(m.group(1), 16) - BASE
                if f['start'] <= t < f['end']:
                    labels.add(t)
        cur = s
        for a in sorted(f['vis']):
            if a > cur:
                g = cur
                while g + 4 <= a:
                    out.append('\t.word\t0x%08X' % struct.unpack_from('<I', d, g)[0])
                    g += 4
                while g < a:
                    out.append('\t.byte\t0x%02X' % d[g]); g += 1
            if a in labels:
                out.append('.L%08X:' % (BASE + a))
            out.append(fmt_ins(f['vis'][a], f, labels))
            cur = a + f['vis'][a].size
        g = (cur + 3) & ~3
        while g + 4 <= f['limit']:
            out.append('\t.word\t0x%08X' % struct.unpack_from('<I', d, g)[0])
            g += 4
        out.append('\t.size %s, .-%s' % (name, name))
        out.append('')
    open(fn, 'w', encoding='utf-8', newline='\n').write('\n'.join(out))
    print('wrote', os.path.basename(fn), len(out), 'lines')
