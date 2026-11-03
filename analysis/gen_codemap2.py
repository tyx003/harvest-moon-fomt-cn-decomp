import struct, collections, os, json
rom = open('D:/Gba/HMCN.gba','rb').read()
CODE_END = 0x0E7A40
OUT = 'D:/Gba/analysis/codemap'
def blt(off):
    h1=rom[off]|(rom[off+1]<<8); h2=rom[off+2]|(rom[off+3]<<8)
    if (h1&0xF800)!=0xF000 or (h2&0xD000)!=0xD000: return None
    S=(h1>>10)&1; i10=h1&0x3FF; J1=(h2>>13)&1; J2=(h2>>11)&1; i11=h2&0x7FF
    I1=1-(J1^S); I2=1-(J2^S)
    imm=(S<<24)|(I1<<23)|(I2<<22)|(i10<<12)|(i11<<1)
    if S: imm-=1<<25
    return (0x08000000+off+4+imm)&0xFFFFFFFF
funcs = []
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p = line.rstrip('\n').split('\t')
    funcs.append(dict(addr=int(p[0],16), name=p[1], size=int(p[2]), callers=int(p[3]),
                      callees=[int(x,16) for x in p[4].split(',') if x],
                      lits=[int(x,16) for x in p[5].split(',') if x]))
starts = {f['addr']: f for f in funcs}
# 自动分类
def classify(f):
    a = f['addr']; o = a-0x08000000; n = f['size']
    b = rom[o:o+n]
    # thunk: push {lr} / ldr r0,[r0] / bl / pop / bx  (12B)
    if n == 12 and b[0]==0x00 and b[1]==0xB5 and b[2]==0x00 and b[3]==0x68 and b[10]==0x01 and b[11]==0xBC:
        return ('thunk', f['callees'][0] if f['callees'] else 0)
    # getter: <=8B, 单 ldr + bx lr
    if n <= 8 and b[-2:]==b'\x70\x47':
        return ('get', 0)
    # wrapper: push {lr} ... 单个 bl ... pop/bx
    if n <= 16 and len(f['callees']) == 1:
        return ('wrap', f['callees'][0])
    return (None, 0)
auto = {}
for f in funcs:
    if not f['name'].startswith('sub_'): continue
    k, t = classify(f)
    if k == 'thunk' and t: auto[f['addr']] = 'thunk_%08X' % t
    elif k == 'wrap' and t: auto[f['addr']] = 'wrap_%08X' % t
    elif k == 'get': auto[f['addr']] = 'get_%08X' % f['addr']
print('自动命名: thunk %d / wrap %d / get %d' % (
    sum(1 for v in auto.values() if v.startswith('thunk_')),
    sum(1 for v in auto.values() if v.startswith('wrap_')),
    sum(1 for v in auto.values() if v.startswith('get_'))))
# 模块聚类：按「稀有被调者」分组
freq = collections.Counter()
for f in funcs:
    for c in f['callees']: freq[c] += 1
members = collections.defaultdict(list)
for f in funcs:
    for c in f['callees']:
        if 2 <= freq[c] <= 40:
            members[c].append(f['addr'])
top = sorted(members.items(), key=lambda kv: -len(kv[1]))[:20]
print()
print('=== 模块簇（共享稀有被调者，>=6 个成员）===')
for c, ms in top[:14]:
    if len(ms) < 6: continue
    nm = starts.get(c, {}).get('name', 'sub_%08X'%c)
    print('  锚点 0x%08X %-22s 成员 %3d 个: %s' % (c, nm, len(ms),
          [hex(x) for x in sorted(ms)[:6]]))
# 写回
for f in funcs:
    if f['addr'] in auto: f['name'] = auto[f['addr']]
with open(os.path.join(OUT,'functions.tsv'),'w') as fh:
    fh.write('addr\tname\tsize\tcallers\tcallees\tdata_refs\n')
    for f in funcs:
        fh.write('%08X\t%s\t%d\t%d\t%s\t%s\n' % (f['addr'], f['name'], f['size'], f['callers'],
                 ','.join('%08X'%c for c in f['callees'][:12]),
                 ','.join('%08X'%c for c in f['lits'][:12])))
with open(os.path.join(OUT,'code.sym'),'w') as fh:
    for f in funcs: fh.write('%08X %s\n' % (f['addr'], f['name']))
print()
print('已写入 functions.tsv / code.sym')