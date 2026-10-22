import re, json, csv, bisect, subprocess
from collections import Counter

MAP = r'D:\Gba\ref\fomt\fomt.map'
ELF = r'D:\Gba\ref\fomt\fomt.elf'
BASE = 0x08000000

# --- exact symbol sizes from the (now byte-exact) ELF ---
nmsize = {}
out = subprocess.run([r'C:\ARMGNU\bin\arm-none-eabi-nm.exe', '-n', '-S', ELF],
                     capture_output=True, text=True).stdout
for line in out.splitlines():
    p = line.split()
    if len(p) >= 4 and p[2] in ('T', 't', 'W', 'w'):
        try: nmsize[int(p[0], 16)] = int(p[1], 16)
        except: pass

lines = open(MAP, encoding='utf-8', errors='replace').read().splitlines()
i = next(k for k, l in enumerate(lines) if l.startswith('.rom '))
secs, cur = [], None
for l in lines[i:]:
    m = re.match(r'\s*\.(\w+)\s+0x([0-9a-f]{8})\s+0x([0-9a-f]+)\s+(\S+)$', l)
    if m:
        cur = (m.group(4), int(m.group(2), 16), int(m.group(3), 16), m.group(1))
        if cur[3].startswith('text'):
            secs.append(cur)
        continue
    m = re.match(r'\s+0x([0-9a-f]{8})\s+(\S+)$', l)
    if m and cur is not None and cur[3].startswith('text'):
        secs[-1] = secs[-1] if secs and secs[-1][0] == cur[0] else secs[-1]
        # symbol belongs to current section
        if secs and secs[-1][0] == cur[0]:
            pass
    if l.startswith('.iwram'):
        break

# simpler: collect symbols with their owning text section
secs, cur = [], None
syms = []
for l in lines[i:]:
    m = re.match(r'\s*\.(\w+)\s+0x([0-9a-f]{8})\s+0x([0-9a-f]+)\s+(\S+)$', l)
    if m:
        cur = (m.group(4), int(m.group(2), 16), int(m.group(3), 16), m.group(1))
        if cur[3].startswith('text'):
            secs.append(cur)
        else:
            cur = None if not m.group(1).startswith('text') else cur
        continue
    m = re.match(r'\s+0x([0-9a-f]{8})\s+(\S+)$', l)
    if m and cur is not None and cur[3].startswith('text'):
        syms.append((cur[0], int(m.group(1), 16), m.group(2)))
    elif l.startswith('.iwram'):
        break

secend = {}
for obj, a, sz, sec in secs:
    secend[obj] = max(secend.get(obj, 0), a + sz)

byobj = {}
for obj, a, n in syms:
    byobj.setdefault(obj, []).append((a, n))

funcs = {}
for obj, lst in byobj.items():
    lst.sort()
    for k, (a, n) in enumerate(lst):
        nxt = lst[k + 1][0] if k + 1 < len(lst) else secend[obj]
        size = nmsize.get(a) or (nxt - a)
        f = funcs.setdefault(a, {'us': a, 'size': size, 'name': n, 'obj': obj})
        if n[0] != '_' or f['name'].startswith(('_._', '__')):
            pass
funcs = sorted(funcs.values(), key=lambda f: f['us'])

match = json.load(open(r'D:\Gba\analysis\match.json'))
us2cn = {}
for rec in match:
    us, cn = rec[0], rec[1]
    if cn:
        us2cn[us] = (cn, rec[2] if len(rec) > 2 else None)

cn_funcs = json.load(open(r'D:\Gba\analysis\funcs.json'))
cnstarts = sorted(f['start'] + BASE for f in cn_funcs)
cnset = set(cnstarts)

def cn_len(cn):
    k = bisect.bisect_right(cnstarts, cn)
    return (cnstarts[k] - cn) if k < len(cnstarts) else None

anchors = sorted((f['us'], us2cn[f['us']][0]) for f in funcs if f['us'] in us2cn)
aus = [a for a, _ in anchors]
def interp(us):
    k = bisect.bisect_left(aus, us)
    if k == 0 or k == len(aus):
        return None, 'no-anchor'
    u0, c0 = anchors[k - 1]
    u1, c1 = anchors[k]
    d0, d1 = c0 - u0, c1 - u1
    if d0 == d1:
        return us + d0, 'interp-exact'
    if u1 - u0 <= 0x40:
        return us + d0, 'interp-guess'
    return None, 'delta-change'

rows = []
for f in funcs:
    us = f['us']
    if us in us2cn:
        cn, score = us2cn[us]; src = 'match'
    else:
        cn, src = interp(us); score = None
    ok = cn in cnset if cn else False
    rows.append({
        'cn_addr': f'{cn:08X}' if cn else '',
        'us_addr': f'{us:08X}',
        'name': f['name'],
        'file': f['obj'].replace('/', '_').replace('.o', ''),
        'size_us': f['size'],
        'size_cn': cn_len(cn) if (cn and ok) else '',
        'match': src,
        'score': '' if score is None else round(score, 2),
        'is_cn_func': 'Y' if ok else 'N',
    })

with open(r'D:\Gba\analysis\cn_us_functions.csv', 'w', newline='', encoding='utf-8') as fp:
    w = csv.DictWriter(fp, fieldnames=list(rows[0].keys()))
    w.writeheader(); w.writerows(rows)

print('US text functions:', len(rows))
print(Counter(r['match'] for r in rows))
print('mapped to known CN func start:', sum(1 for r in rows if r['is_cn_func'] == 'Y'))
