import csv, re, subprocess, sys
from collections import Counter

OBJDUMP = r'C:\ARMGNU\bin\arm-none-eabi-objdump.exe'
US = r'D:\Gba\ref\fomt\baserom.gba'
CN = r'D:\Gba\HMCN.gba'
BASE = 0x08000000
ADDR = re.compile(r'0x[0-9a-f]{6,8}')

def dis(path, start, end):
    out = subprocess.run([OBJDUMP, '-D', '-b', 'binary', '-m', 'armv4t', '-M', 'force-thumb',
                          '--adjust-vma=0x08000000', f'--start-address=0x{start:08x}',
                          f'--stop-address=0x{end:08x}', path], capture_output=True, text=True).stdout
    ins = []
    for line in out.splitlines():
        m = re.match(r'^\s*([0-9a-f]+):\s+([0-9a-f ]+)\s+(\S+.*)$', line)
        if not m:
            continue
        ops = ADDR.sub('ADDR', m.group(3).strip())
        ins.append(ops)
    return ins

def verdict(a, b):
    if a == b:
        return 'identical'
    if len(a) != len(b):
        return 'shape'
    # normalize branch/literal addresses already done; still diff?
    return 'code'

rows = list(csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv', encoding='utf-8')))
sel = [r for r in rows if r['cn_addr'] and r['size_us'] and r['size_cn'] and r['file'] in sys.argv[1:]]
print('selected', len(sel))
res = Counter()
detail = Counter()
for r in sel:
    ua = int(r['us_addr'], 16); ca = int(r['cn_addr'], 16)
    usz, csz = int(r["size_us"]), int(r["size_us"])
    a = dis(US, ua, ua + usz)
    b = dis(CN, ca, ca + csz)
    v = verdict(a, b)
    res[v] += 1
    if v != 'identical' and detail[r['file']] < 3:
        detail[r['file']] += 1
        print('---', r['name'], r['us_addr'], r['cn_addr'], v, len(a), len(b))
        for x, y in zip(a[:14], b[:14]):
            if x != y:
                print('   US:', x)
                print('   CN:', y)
print(res)
