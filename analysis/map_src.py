import re, os, json, struct

STAN = r'D:\Gba\ref\fomt'
ROM = r'D:\Gba\HMCN.gba'
d = open(ROM, 'rb').read()
BASE = 0x08000000
CODE_END = 0xE7A40

# ---- 1. lds order ----
lds = open(os.path.join(STAN, 'fomt.lds')).read()
body = lds.split('.rom : ALIGN(4)')[1].split('} > ROM')[0]
order = re.findall(r'(?:src|asm)/[A-Za-z0-9_]+\.o\(\.text[^)]*\)', body)

# ---- 2. asm labels ----
label_re = re.compile(r'^([A-Za-z_][\w]*):\s*@\s*0x([0-9A-Fa-f]{8})')
asm_funcs = {}
for fn in os.listdir(os.path.join(STAN, 'asm')):
    if not fn.endswith('.s'):
        continue
    lst = []
    for line in open(os.path.join(STAN, 'asm', fn), encoding='utf-8', errors='ignore'):
        m = label_re.match(line.strip())
        if m:
            lst.append((int(m.group(2), 16), m.group(1)))
    asm_funcs['asm/' + fn[:-2] + '.o'] = lst

# ---- 3. source function names ----
def src_funcs(path):
    names = []
    lines = open(path, encoding='utf-8', errors='ignore').read().splitlines()
    for i, line in enumerate(lines):
        s = line.strip()
        if not s or s.startswith('//') or s.startswith('#'):
            continue
        if s.startswith('EC void func_'):
            m = re.match(r'EC void (func_[0-9A-Fa-f]{8})', s)
            if m:
                names.append(m.group(1)); continue
        if '::' in s and '(' in s and not s.rstrip().endswith(';'):
            m = re.match(r'^[A-Za-z_][\w:<>,*&\s\[\]]*?(\w+)::(~?\w+)\s*\(', s)
            if m:
                names.append(m.group(1) + '::' + m.group(2))
                continue
        if '(' in s and s.endswith(')') and not s.endswith(';') and not s.startswith('return'):
            if i + 1 < len(lines) and lines[i+1].strip().startswith('{'):
                m = re.match(r'^[A-Za-z_][\w:<>,*&\s\[\]]*\b(\w+)\s*\(', s)
                if m:
                    names.append(m.group(1))
    return names

# ---- 4. our functions ----
funcs = [x for x in json.load(open(r'D:\Gba\analysis\funcs.json')) if x['start'] < CODE_END]
funcs.sort(key=lambda x: x['start'])
starts = [f['start'] for f in funcs]

raw = json.load(open(r'D:\Gba\analysis\match.json'))
stan2our = {}
for a, b, sc, n in raw:
    if b is not None:
        stan2our[a] = b

# ---- 5. walk order ----
cur = 0
mapping = []
for obj in order:
    key = obj.split('(')[0]
    if key.startswith('asm/'):
        lst = asm_funcs.get(key, [])
        for addr, name in lst:
            our = stan2our.get(addr)
            if our is None:
                continue
            while cur < len(starts) and starts[cur] < our - BASE:
                cur += 1
            if cur < len(starts) and starts[cur] == our - BASE:
                mapping.append((starts[cur], name, key))
                cur += 1
    else:
        # src object
        base = os.path.basename(key)[:-2]
        path = os.path.join(STAN, 'src', base + ('.cc' if os.path.exists(os.path.join(STAN,'src',base+'.cc')) else '.c'))
        if not os.path.exists(path):
            continue
        names = src_funcs(path)
        for nm in names:
            while cur < len(starts) and starts[cur] in [m[0] for m in mapping[-1:]]:
                cur += 1
            if cur < len(starts):
                mapping.append((starts[cur], nm, key))
                cur += 1

print('order objects', len(order))
print('mapped', len(mapping))
for m in mapping[:40]:
    print(f"  {m[0]+0x08000000:08X}  {m[1]:32s} {m[2]}")
json.dump(mapping, open(r'D:\Gba\analysis\src_mapping.json','w'))
