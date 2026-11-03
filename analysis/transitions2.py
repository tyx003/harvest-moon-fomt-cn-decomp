
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
TB=0x0803A6B0; ST=0x080F8230
hs=sorted(set(u32(TB+m*4) for m in range(52)))
def nxt(a):
    for b in hs:
        if b>a: return b
    return 0x0803A8C0
CACHE={}
def loc2map(loc):
    if loc in CACHE: return CACHE[loc]
    if loc>51: CACHE[loc]=None; return None
    h=u32(TB+loc*4); e=nxt(h); rets=[]
    i=h-0x08000000
    while i<e-0x08000000:
        w=rom[i]|(rom[i+1]<<8)
        if (w&0xF800)==0x2000: rets.append(w&0xFF)
        i+=2
    v=rets[-1] if rets else None   # 取最后一个（r4!=3 的那个）
    CACHE[loc]=v
    return v
def code_of(addr):
    o=addr-0x08000000
    size=u32(addr+4); p=o+8+4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE': return rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return None
SIZE={0x13:2,0x14:2,0x17:2,0x18:5,0x19:5,0x1A:5,0x1B:5,0x1C:5,0x1D:5,0x1E:5,0x21:5,0x22:3,0x23:2,0x24:5}
rows=[]
for idx in range(1,1329):
    a=u32(ST+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    c=code_of(a)
    if not c or len(c)<5: continue
    ops=c[4:]; args=[]; i=0
    while i<len(ops):
        op=ops[i]&0x7F
        if op==0x23: args.append(ops[i+1]); i+=2
        elif op==0x22: args.append(struct.unpack_from('<H',ops,i+1)[0]); i+=3
        elif op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]
            if v==0x16 and len(args)>=3:
                loc,x,y=args[-3],args[-2],args[-1]
                rows.append((idx,idx*2,a,loc,loc2map(loc),x,y))
            args=[]; i+=5
        elif 0x18<=op<=0x1E: args=[]; i+=5
        else: i+=SIZE.get(op,1)
L=['脚本索引\t事件id\t脚本地址\tlocation\t目标地图\tX\tY']
for r in rows: L.append('%d\t0x%04X\t0x%08X\t%d\t%s\t%d\t%d' % (r[0],r[1],r[2],r[3],r[4] if r[4] is not None else '?',r[5],r[6]))
open('D:/Gba/analysis/map_transitions.tsv','w',encoding='utf-8').write(chr(10).join(L))
print('切图记录 %d 条' % len(rows))
for r in rows[:10]: print('  #%-4d loc=%-3d -> map %-4s @(%d,%d)' % (r[0],r[3],r[4],r[5],r[6]))
