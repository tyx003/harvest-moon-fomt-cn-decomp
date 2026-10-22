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
    if k == 0: k = 1
    if k >= len(anch): k = len(anch)-1
    # prefer the nearest anchor
    u, c = anch[k-1] if (k < len(anch) and a - anch[k-1][0] <= anch[k][0] - a) or k>=len(anch) else anch[k]
    return c - u

res = []
for obj, a, sz in objs:
    ca = a + delta(a)
    u = us[a-BASE:a-BASE+sz]; c = cn[ca-BASE:ca-BASE+sz]
    m = sum(1 for x,y in zip(u,c) if x==y)/sz if sz and len(c)==len(u) else 0
    res.append([obj,a,sz,ca,m])
res.sort(key=lambda o: o[3])
print('delta at start: 0x%X' % delta(0x080000C0))
print(f"{'obj':30s} {'us':>10s} {'cn':>10s} {'match':>7s}")
for o in res:
    flag='OK  ' if o[4]==1.0 else ('~   ' if o[4]>0.9 else ('?   ' if o[4]>0.3 else '    '))
    print(f"{flag}{o[0]:28s} 0x{o[1]-BASE:06X} 0x{o[3]-BASE:06X} {o[4]:6.1%}")
