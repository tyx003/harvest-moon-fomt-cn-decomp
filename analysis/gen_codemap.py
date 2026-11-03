import struct, collections, os
rom = open('D:/Gba/HMCN.gba','rb').read()
CODE_END = 0x0E7A40
OUT = 'D:/Gba/analysis/codemap'
os.makedirs(OUT, exist_ok=True)
def blt(off):
    h1=rom[off]|(rom[off+1]<<8); h2=rom[off+2]|(rom[off+3]<<8)
    if (h1&0xF800)!=0xF000 or (h2&0xD000)!=0xD000: return None
    S=(h1>>10)&1; i10=h1&0x3FF; J1=(h2>>13)&1; J2=(h2>>11)&1; i11=h2&0x7FF
    I1=1-(J1^S); I2=1-(J2^S)
    imm=(S<<24)|(I1<<23)|(I2<<22)|(i10<<12)|(i11<<1)
    if S: imm-=1<<25
    return (0x08000000+off+4+imm)&0xFFFFFFFF
bl = collections.Counter()
for i in range(0, CODE_END-4, 2):
    t = blt(i)
    if t and 0x08000000 <= t < 0x08000000+CODE_END: bl[t]+=1
def is_prologue(i):
    h = rom[i]|(rom[i+1]<<8)
    if not (0xB400 <= h <= 0xB5FF): return False
    if i < 2: return True
    p = rom[i-2]|(rom[i-1]<<8)
    return p in (0x4770, 0x46C0, 0x0000) or (p & 0xFF00) == 0xBD00
pro = set()
for i in range(0, CODE_END-4, 2):
    if is_prologue(i): pro.add(0x08000000+i)
entries = sorted(set(bl) | pro)
def cstr(a, maxlen=48):
    o = a-0x08000000
    if o < 0 or o >= len(rom): return ''
    out = []
    for k in range(maxlen):
        if o+k >= len(rom): break
        c = rom[o+k]
        if c == 0: break
        if 32 <= c < 127: out.append(chr(c))
        else: return ''
    s = ''.join(out)
    return s if len(s) >= 4 else ''
KNOWN = {}
for line in open('D:/Gba/analysis/portraits/portraits.sym'):
    p = line.split()
    if len(p)==2: KNOWN[int(p[0],16)] = p[1]
rows = []
for k,a in enumerate(entries):
    e = entries[k+1] if k+1 < len(entries) else 0x08000000+CODE_END
    calls = []; lits = []
    for i in range(a-0x08000000, e-0x08000000, 2):
        t = blt(i)
        if t: calls.append(t)
        h = rom[i]|(rom[i+1]<<8)
        if (h & 0xF800) == 0x4800:
            pc = (0x08000000+i+4) & ~3
            lit = pc + ((h & 0xFF)*4)
            lo = lit - 0x08000000
            if 0 <= lo < CODE_END:
                v = struct.unpack_from('<I', rom, lo)[0]
                if 0x08000000 <= v < 0x08800000: lits.append(v)
    name = KNOWN.get(a, 'sub_%08X' % a)
    rows.append(dict(addr=a, end=e, size=e-a, name=name, callers=bl.get(a,0),
                     callees=sorted(set(calls)), lits=sorted(set(lits))))
with open(os.path.join(OUT,'functions.tsv'),'w') as f:
    f.write('addr\tname\tsize\tcallers\tcallees\tdata_refs\n')
    for r in rows:
        f.write('%08X\t%s\t%d\t%d\t%s\t%s\n' % (
            r['addr'], r['name'], r['size'], r['callers'],
            ','.join('%08X'%c for c in r['callees'][:12]),
            ','.join('%08X'%c for c in r['lits'][:12])))
with open(os.path.join(OUT,'code.sym'),'w') as f:
    for r in rows: f.write('%08X %s\n' % (r['addr'], r['name']))
size_total = sum(r['size'] for r in rows)
print('函数数: %d' % len(rows))
print('总覆盖: %d 字节 (%.1f%%)' % (size_total, 100.0*size_total/CODE_END))
print('已命名: %d' % sum(1 for r in rows if not r['name'].startswith('sub_')))
print('被调用过的: %d' % sum(1 for r in rows if r['callers']>0))
print('无调用者的: %d' % sum(1 for r in rows if r['callers']==0))
import statistics
print('平均大小: %.0f 字节, 中位数 %d' % (size_total/len(rows), statistics.median(r['size'] for r in rows)))
print()
print('=== 最大的 15 个函数 ===')
for r in sorted(rows, key=lambda x:-x['size'])[:15]:
    print('  0x%08X %6d B  %-28s callers=%d' % (r['addr'], r['size'], r['name'], r['callers']))
print()
print('=== 被调用最多的 15 个 ===')
for r in sorted(rows, key=lambda x:-x['callers'])[:15]:
    print('  0x%08X %6d B  %-28s callers=%d' % (r['addr'], r['size'], r['name'], r['callers']))