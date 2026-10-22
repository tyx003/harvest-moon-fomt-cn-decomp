import csv
rows = list(csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv', encoding='utf-8')))
cn2us = {}
for r in rows:
    if r['cn_addr']:
        cn2us.setdefault(int(r['cn_addr'],16), r)
src = r'D:\Gba\recon\fomt_cn\MAPPING.csv'
import shutil
shutil.copy(src, src + '.bak')
old = list(csv.DictReader(open(src, encoding='utf-8')))
filled = 0
out = []
for o in old:
    cn = int(o['our_addr'], 16)
    r = cn2us.get(cn)
    o2 = dict(o)
    if r:
        o2['stan_addr'] = str(int(r['us_addr'], 16))
        filled += 1
    out.append(o2)
with open(src, 'w', newline='', encoding='utf-8') as fp:
    w = csv.DictWriter(fp, fieldnames=old[0].keys()); w.writeheader(); w.writerows(out)
print('rows', len(out), 'filled stan_addr', filled)
