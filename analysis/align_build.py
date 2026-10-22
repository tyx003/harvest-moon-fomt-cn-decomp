import re, os, json
import capstone

SYM = r'D:\Gba\analysis\usa_symbols.txt'
BUILD = r'D:\Gba\ref\fomt\fomt.gba'
RETAIL = r'D:\Gba\ref\fomt\baserom.gba'
BASE = 0x08000000

build = open(BUILD,'rb').read()
retail = open(RETAIL,'rb').read()
md = capstone.Cs(capstone.CS_ARCH_ARM, capstone.CS_MODE_THUMB)

syms = []
for line in open(SYM):
    p = line.split()
    if len(p) == 4:
        a, sz, typ, name = p
        syms.append((int(a,16), int(sz,16), typ, name))
    elif len(p) == 3:
        a, typ, name = p
        syms.append((int(a,16), 0, typ, name))

# anchors from func_ names
anchors = []
for a, sz, typ, name in syms:
    if typ not in ('T','t'): continue
    m = re.fullmatch(r'func_([0-9A-Fa-f]{8})', name)
    if m and a < 0x080F0000:
        anchors.append((a, int(m.group(1),16)))
anchors.sort()
print('anchors', len(anchors))

def delta_for(addr):
    # nearest anchor at or before addr
    lo, hi = 0, len(anchors)-1
    idx = -1
    while lo <= hi:
        mid = (lo+hi)//2
        if anchors[mid][0] <= addr:
            idx = mid; lo = mid+1
        else:
            hi = mid-1
    return (anchors[idx][1] - anchors[idx][0]) if idx >= 0 else 0

def seq(buf, addr, n=6):
    out = []
    for i in md.disasm(buf[addr-BASE:addr-BASE+200], addr):
        out.append(i.mnemonic)
        if len(out) >= n: break
    return out

out = []
matched = 0; total = 0; failed = []
for a, sz, typ, name in syms:
    if typ not in ('T','t') or not (0x080000C0 <= a < 0x080E7A40):
        continue
    if re.fullmatch(r'func_[0-9A-Fa-f]{8}', name):
        continue
    total += 1
    d = delta_for(a)
    cand = a - d
    ok = False
    if 0 <= cand-BASE < len(retail):
        s1 = seq(build, a); s2 = seq(retail, cand)
        k = min(len(s1), len(s2))
        if k >= 2 and s1[:k] == s2[:k]:
            ok = True
    if ok:
        matched += 1
        out.append((a, cand, d, name))
    else:
        failed.append((a, name, d, sz))

print('src-ish symbols', total, 'matched', matched, 'failed', len(failed))
for row in out[:15]:
    print(f"  build {row[0]:08X} retail {row[1]:08X} d={row[2]:+#x} {row[3]}")
print('--- failed sample')
for f in failed[:15]:
    print(f"  build {f[0]:08X} d={f[2]:+#x} size={f[3]} {f[1]}")
json.dump(out, open(r'D:\Gba\analysis\src_addr_map.json','w'))
