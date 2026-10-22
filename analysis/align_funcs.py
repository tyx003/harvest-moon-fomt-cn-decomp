import json, csv, bisect
BASE = 0x08000000

us = list(csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions.csv', encoding='utf-8')))
us = [{'a': int(r['us_addr'], 16), 'sz': int(r['size_us'] or 0), 'name': r['name'],
       'file': r['file'], 'cn': int(r['cn_addr'], 16) if r['cn_addr'] else None,
       'src': r['match']} for r in us]
us.sort(key=lambda f: f['a'])

cnf = json.load(open(r'D:\Gba\analysis\funcs.json'))
cn = [{'a': f['start'] + BASE, 'sz': f['end'] - f['start'], 'n': f['n']} for f in cnf]
cn.sort(key=lambda f: f['a'])
cna = [f['a'] for f in cn]
cnidx = {f['a']: i for i, f in enumerate(cn)}

# anchors from reliable matches that land on a CN function start
anchors = [(i, cnidx[f['cn']]) for i, f in enumerate(us) if f['src'] == 'match' and f['cn'] in cnidx]

def sim(usz, csz):
    if usz <= 0 or csz <= 0: return 4.0
    r = abs(usz - csz) / max(usz, csz)
    if abs(usz - csz) <= 2: return 0.0
    if r <= 0.25: return r
    if r <= 0.6: return 1.0 + r
    return 6.0

def align(ulo, uhi, clo, chi):
    """DP align us[ulo:uhi] with cn[clo:chi]; returns list of (u,c) pairs"""
    n, m = uhi - ulo, chi - clo
    if n == 0 or m == 0: return []
    GAP = 1.2
    INF = 1e18
    prev = [j * GAP for j in range(m + 1)]
    ptr = [[0] * (m + 1) for _ in range(n + 1)]
    for j in range(1, m + 1): ptr[0][j] = 1
    for i in range(1, n + 1):
        cur = [i * GAP] + [INF] * m
        ptr[i][0] = 2
        ui = us[ulo + i - 1]
        for j in range(1, m + 1):
            cj = cn[clo + j - 1]
            diag = prev[j - 1] + sim(ui['sz'], cj['sz'])
            up = prev[j] + GAP
            left = cur[j - 1] + GAP
            best, p = diag, 0
            if up < best: best, p = up, 1
            if left < best: best, p = left, 2
            cur[j] = best; ptr[i][j] = p
        prev = cur
    i, j, out = n, m, []
    while i > 0 and j > 0:
        p = ptr[i][j]
        if p == 1: i -= 1
        elif p == 2: j -= 1
        else:
            out.append((ulo + i - 1, clo + j - 1)); i -= 1; j -= 1
    out.reverse()
    return out

pairs = {}
for k in range(len(anchors) - 1):
    (ui, ci), (uj, cj) = anchors[k], anchors[k + 1]
    for u, c in align(ui + 1, uj, ci + 1, cj):
        pairs[u] = c
for ui, ci in anchors:
    pairs[ui] = ci

rows = []
for i, f in enumerate(us):
    c = pairs.get(i)
    cnf = cn[c] if c is not None else None
    rows.append({
        'cn_addr': f"{cnf['a']:08X}" if cnf else '',
        'us_addr': f"{f['a']:08X}",
        'name': f['name'], 'file': f['file'],
        'size_us': f['sz'],
        'size_cn': cnf['sz'] if cnf else '',
        'delta_size': (cnf['sz'] - f['sz']) if cnf else '',
        'how': 'match' if f['src'] == 'match' else ('aligned' if cnf else 'unmapped'),
    })

with open(r'D:\Gba\analysis\cn_us_functions2.csv', 'w', newline='', encoding='utf-8') as fp:
    w = csv.DictWriter(fp, fieldnames=list(rows[0].keys())); w.writeheader(); w.writerows(rows)

mapped = sum(1 for r in rows if r['cn_addr'])
print('US funcs', len(rows), 'mapped', mapped)
big = [r for r in rows if r['delta_size'] != '' and abs(r['delta_size']) > 4]
print('size differs >4 bytes:', len(big))
from collections import Counter
print(Counter(r['file'] for r in big).most_common(8))
