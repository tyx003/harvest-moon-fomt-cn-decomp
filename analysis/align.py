import re, glob, os, json, struct, sys
import capstone

ASM_DIR = r'D:\Gba\ref\fomt\asm'
ROM = r'D:\Gba\HMCN.gba'
d = open(ROM, 'rb').read()
N = len(d)
BASE = 0x08000000
md = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_THUMB)
md.detail = False

def u16(o): return d[o] | (d[o+1] << 8)

# BL targets (thumb) in first 0x100000
bl_targets = set()
for a in range(0, 0x100000, 2):
    h1 = u16(a); h2 = u16(a+2) if a+2 < N else 0
    if (h1 & 0xF800) == 0xF000 and (h2 & 0xF800) == 0xF800:
        s = (h1 >> 10) & 1; j1 = (h2 >> 13) & 1; j2 = (h2 >> 11) & 1
        i1 = 1 - (j1 ^ s); i2 = 1 - (j2 ^ s)
        off = (s << 24) | (i1 << 23) | (i2 << 22) | ((h1 & 0x3FF) << 12) | ((h2 & 0x7FF) << 1)
        if s: off -= 1 << 25
        tgt = a + 4 + off
        if 0 <= tgt < 0x100000: bl_targets.add(tgt)

def is_prologue(a):
    o = a - BASE
    if o < 0 or o % 2 or o+1 >= N: return False
    h = u16(o)
    return 0xB400 <= h <= 0xB5FF and (h & 0x0100) != 0

FUNC_RE = re.compile(r'^([A-Za-z_][\w]*):\s*@\s*0x([0-9A-Fa-f]{8})')
INS_RE = re.compile(r'^\s+([a-z][a-z0-9.]*)\s*(.*)$')

def parse_file(fn):
    funcs = []; cur = None
    for line in open(fn, encoding='utf-8', errors='ignore'):
        s = line.rstrip('\n')
        m = FUNC_RE.match(s.strip())
        if m:
            if cur: funcs.append(cur)
            cur = {'name': m.group(1), 'addr': int(m.group(2), 16), 'ins': [], 'file': os.path.basename(fn)}
            continue
        if cur is None or not s.strip(): continue
        if s.lstrip().startswith('.') or s.lstrip().startswith('@'): continue
        m = INS_RE.match(s)
        if m:
            mn = m.group(1).lower()
            if mn.startswith('thumb_func') or mn.startswith('arm_func'): continue
            ops = m.group(2).split('@')[0].strip()
            cur['ins'].append((mn, ops))
    if cur: funcs.append(cur)
    return funcs

allf = []
for fn in sorted(glob.glob(os.path.join(ASM_DIR, '*.s'))):
    allf.extend(parse_file(fn))
allf = [f for f in allf if f['addr'] < 0x080F0000 and f['ins']]
allf.sort(key=lambda f: f['addr'])
print('funcs in code region', len(allf), flush=True)

def norm_ops(ops):
    ops = re.sub(r'\.L[0-9A-Fa-f]+|func_[0-9A-Fa-f]{8}|[A-Za-z_]\w*', 'N', ops)
    return ops.replace(' ', '')

def sig_from(ins, k=10):
    return [(mn, norm_ops(ops)) for mn, ops in ins[:k]]

def our_sig(addr, k=10):
    off = addr - BASE
    out = []
    for i in md.disasm(d[off:off+80], addr):
        out.append((i.mnemonic.lower(), norm_ops(i.op_str)))
        if len(out) >= k: break
    return out

def score(a, b):
    n = 0
    for x, y in zip(a, b):
        if x[0] != y[0]: break
        n += 1
    # partial credit for operand equality
    return n + sum(0.25 for x, y in zip(a[:n], b[:n]) if x[1] == y[1])

delta = 0
matches = []
cache = {}
for idx, f in enumerate(allf):
    expect = f['addr'] + delta
    s = sig_from(f['ins'])
    cands = [expect]
    for a in range(expect - 0x300, expect + 0x301, 2):
        if is_prologue(a) or (a - BASE) in bl_targets:
            cands.append(a)
    best = None; best_sc = -1
    for c in cands:
        if c < 0 or c >= 0x080F0000: continue
        if c not in cache: cache[c] = our_sig(c)
        sc = score(s, cache[c])
        if sc > best_sc:
            best_sc = sc; best = c
            if sc >= len(s) + 0.25*len(s): break
    if best_sc >= 5:
        delta = best - f['addr']
        matches.append((f['addr'], best, round(best_sc,2), f['name']))
    else:
        matches.append((f['addr'], None, round(best_sc,2), f['name']))
    if idx % 200 == 0:
        print(idx, f"{f['addr']:08X}", 'delta', hex(delta), flush=True)

ok = sum(1 for m in matches if m[1] is not None)
print('matched', ok, 'of', len(matches))
json.dump(matches, open(r'D:\Gba\analysis\match.json','w'))
