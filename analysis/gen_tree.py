import json, re, struct, os, shutil, glob
import capstone

ROM = r'D:\Gba\HMCN.gba'
STAN = r'D:\Gba\ref\fomt'
OUT = r'D:\Gba\recon\fomt_cn'
d = open(ROM, 'rb').read()
N = len(d)
BASE = 0x08000000
CODE_END = 0xE7A40

os.makedirs(OUT, exist_ok=True)
for sub in ('src', 'asm', 'include', 'data'):
    os.makedirs(os.path.join(OUT, sub), exist_ok=True)

# ---------- 1. copy Stan sources ----------
for fn in glob.glob(os.path.join(STAN, 'src', '*.cc')):
    dst = os.path.join(OUT, 'src', os.path.basename(fn)[:-3] + '.cpp')
    shutil.copyfile(fn, dst)
for fn in glob.glob(os.path.join(STAN, 'src', '*.c')):
    shutil.copyfile(fn, os.path.join(OUT, 'src', os.path.basename(fn)))
for fn in glob.glob(os.path.join(STAN, 'src', '*.s')):
    b = os.path.basename(fn)
    if b == 'sound_data.s':
        continue          # incbin with US offsets, skip (data)
    shutil.copyfile(fn, os.path.join(OUT, 'src', b))
for fn in glob.glob(os.path.join(STAN, 'include', '*')):
    if os.path.isfile(fn):
        shutil.copyfile(fn, os.path.join(OUT, 'include', os.path.basename(fn)))

# ---------- 2. build our functions ----------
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
starts = sorted(o for o in starts if o < CODE_END)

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
        if mn == 'pop' and 'pc' in ops: pass
        elif mn.startswith('ldm') and 'pc' in ops: pass
        elif mn in ('bx','blx') and ops.startswith('r'): pass
        elif mn == 'b':
            try:
                t = int(ops.lstrip('#'),16) - BASE
                if s <= t < limit: work.append(t)
            except ValueError: pass
        elif mn.startswith('b') and mn not in ('bl','bx','blx','bkpt'):
            try:
                t = int(ops.lstrip('#'),16) - BASE
                if s <= t < limit: work.append(t)
            except ValueError: pass
            work.append(nxt)
        else:
            work.append(nxt)
    return vis, data

funcs = []
for i, s in enumerate(starts):
    limit = starts[i+1] if i+1 < len(starts) else CODE_END
    md = md_a if s < 0x18C else md_t
    vis, data = build(s, limit, md)
    if not vis: continue
    end = max(a + vis[a].size for a in vis)
    funcs.append(dict(start=s, end=end, limit=limit, vis=vis,
                      mode=('arm' if s < 0x18C else 'thumb')))

# ---------- 3. assign Stan file ----------
def parse_stan_files():
    files = {}
    reg = re.compile(r'^([A-Za-z_][\w]*):\s*@\s*0x([0-9A-Fa-f]{8})')
    for fn in glob.glob(os.path.join(STAN, 'asm', '*.s')):
        base = os.path.basename(fn)
        lst = []
        for line in open(fn, encoding='utf-8', errors='ignore'):
            m = reg.match(line.strip())
            if m:
                lst.append(int(m.group(2), 16))
        if lst:
            files[base] = sorted(lst)
    return files

stan_files = parse_stan_files()
# our function start -> stan file (via matched stan addr)
def file_of(stan_addr):
    for fn, addrs in stan_files.items():
        if addrs and addrs[0] <= stan_addr <= addrs[-1]:
            return fn
    return None

matched = sorted(((s, v[0], v[1]) for s, v in stan_by_our.items()))  # our, stan, name
assign = {}
for s, a, name in matched:
    f = file_of(a)
    if f: assign[s] = f
# unmatched: nearest previous matched
prev_file = 'main.s'
all_sorted = sorted(funcs, key=lambda x: x['start'])
for f in all_sorted:
    if f['start'] in assign: prev_file = assign[f['start']]
    else: assign[f['start']] = prev_file

# ---------- 4. emit asm grouped by stan file ----------
name_by_our = {s: ('sub_%08X' % (BASE + s)) for s in (f['start'] for f in funcs)}
for s, a, name in matched:
    name_by_our[s] = name              # Stan (US) label

groups = {}
for f in funcs:
    groups.setdefault(assign[f['start']], []).append(f)

def fmt(f, ins, labels, names):
    mn, ops = ins.mnemonic, ins.op_str
    if mn == 'b' or mn == 'bl' or (mn.startswith('b') and mn not in ('bl','bx','blx','bkpt')):
        m = re.match(r'^#?(0x[0-9a-f]+)$', ops)
        if m:
            t = int(m.group(1),16) - BASE
            if f['start'] <= t < f['end']:
                ops = '.L%08X' % (BASE + t)
            elif t in name_by_our:
                ops = name_by_our[t]
            else:
                ops = 'sub_%08X' % (BASE + t)
    return '\t%s\t%s' % (mn, ops)

MAP = []
for fname, fl in sorted(groups.items()):
    fl.sort(key=lambda x: x['start'])
    path = os.path.join(OUT, 'asm', fname)
    out = []
    w = out.append
    w('@ reconstruction of %s' % fname)
    w('@ functions: %d   rom range: 0x%06X - 0x%06X' % (len(fl), fl[0]['start'], fl[-1]['end']))
    w('@ labels follow the Stan (US) naming; "ours" is this ROM address')
    w('')
    for f in fl:
        s = f['start']; end = f['end']
        nm = name_by_our[s]
        st = stan_by_our.get(s)
        out.append('@ ============================================================')
        if st:
            out.append('@ %s   stan 0x%08X   ours 0x%08X (rom 0x%06X)' % (nm, st[0], BASE + s, s))
        else:
            out.append('@ %s   no stan match   ours 0x%08X (rom 0x%06X)' % (nm, BASE + s, s))
        out.append('@ ============================================================')
        out.append('\t.%s' % f['mode'])
        if f['mode'] == 'thumb':
            out.append('\t.thumb_func')
        out.append('\t.global %s' % nm)
        out.append('\t.type %s, %%function' % nm)
        out.append('%s:' % nm)
        labels = set()
        for a in sorted(f['vis']):
            ins = f['vis'][a]
            m = re.match(r'^#?(0x[0-9a-f]+)$', ins.op_str)
            if ins.mnemonic.startswith('b') and m:
                t = int(m.group(1),16) - BASE
                if f['start'] <= t < f['end']: labels.add(t)
        cur = s
        for a in sorted(f['vis']):
            if a > cur:
                g = cur
                while g + 4 <= a:
                    out.append('\t.word\t0x%08X' % struct.unpack_from('<I', d, g)[0]); g += 4
                while g < a:
                    out.append('\t.byte\t0x%02X' % d[g]); g += 1
            if a in labels:
                out.append('.L%08X:' % (BASE + a))
            out.append(fmt(f, f['vis'][a], labels, name_by_our))
            cur = a + f['vis'][a].size
        g = (cur + 3) & ~3
        while g + 4 <= f['limit']:
            out.append('\t.word\t0x%08X' % struct.unpack_from('<I', d, g)[0]); g += 4
        out.append('\t.size %s, .-%s' % (nm, nm))
        out.append('')
        MAP.append((BASE + s, st[0] if st else '', nm, fname, f['mode'], end - s))
    open(path, 'w', encoding='utf-8', newline='\n').write('\n'.join(out))
    print('wrote asm/%s %d funcs' % (fname, len(fl)))

with open(os.path.join(OUT, 'MAPPING.csv'), 'w', encoding='utf-8', newline='\n') as fh:
    fh.write('our_addr,stan_addr,name,file,mode,size\n')
    for row in sorted(MAP):
        fh.write('%08X,%s,%s,%s,%s,%d\n' % row)

print('total funcs', len(MAP))
