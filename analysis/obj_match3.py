import csv, re, bisect
BASE = 0x08000000
us = open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
cn = open(r'D:\Gba\HMCN.gba','rb').read()
lines = open(r'D:\Gba\ref\fomt\fomt.map', encoding='utf-8', errors='replace').read().splitlines()
i = next(k for k, l in enumerate(lines) if l.startswith('.rom '))
objs = []
for l in lines[i:]:
    m = re.match(r'\s*\.(\w+)\s+0x([0-9a-f]{8})\s+0x([0-9a-f]+)\s+(\S+)$', l)
    if m and m.group(1).startswith('text'):
        objs.append([m.group(4), int(m.group(2), 16), int(m.group(3), 16)])
    elif l.startswith('.iwram'):
        break

rows = list(csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv', encoding='utf-8')))
anch = sorted((int(r['us_addr'],16), int(r['cn_addr'],16)) for r in rows if r['cn_addr'] and r['how']=='match')
ad = [a for a,_ in anch]
def delta(a):
    k = bisect.bisect_left(ad, a)
    if k == 0: return anch[0][1]-anch[0][0]
    if k >= len(anch): return anch[-1][1]-anch[-1][0]
    return (anch[k-1][1]-anch[k-1][0]) if (a-anch[k-1][0] <= anch[k][0]-a) else (anch[k][1]-anch[k][0])

res = []
for obj, a, sz in objs:
    if sz > 0x8000:      # huge blobs: skip brute force, keep estimate
        cand = [a + delta(a)]
    else:
        base = a + delta(a)
        cand = [base + k*2 for k in range(-96, 97)]
    best = (0, None)
    u = us[a-BASE:a-BASE+sz]
    for ca in cand:
        if ca < BASE or ca + sz > BASE + len(cn): continue
        c = cn[ca-BASE:ca-BASE+sz]
        m = sum(1 for x,y in zip(u,c) if x==y)/sz
        if m > best[0]: best = (m, ca)
    res.append([obj, a, sz, best[1], best[0], delta(a)])

res.sort(key=lambda o: o[3] or 0)
exact = [o for o in res if o[4] == 1.0]
near  = [o for o in res if 0.95 <= o[4] < 1.0]
import csv as _csv
with open('D:/Gba/analysis/cn_obj_match.csv','w',newline='',encoding='utf-8') as _f:
    _w=_csv.writer(_f); _w.writerow(['obj','us_start','us_size','cn_start','match','delta_anchor'])
    for _o in res:
        _w.writerow([_o[0], '0x%08X'%_o[1], _o[2], ('0x%08X'%_o[3]) if _o[3] else '', round(_o[4],4),
                     '0x%X'%(_o[5]&0xffffffff)])
print('objects', len(res), 'exact', len(exact), '>=95%', len(near))
print()
for o in res:
    flag = 'OK  ' if o[4]==1.0 else ('~   ' if o[4]>=0.95 else ('?   ' if o[4]>=0.5 else '!!  '))
    print(f"{flag}{o[0]:30s} us=0x{o[1]-BASE:06X} cn=0x{(o[3] or 0)-BASE:06X} match={o[4]:6.1%} delta0=0x{o[5]&0xffffffff:X}")
