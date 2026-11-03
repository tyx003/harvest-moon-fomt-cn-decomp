
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24; ST=0x080F8230; TB=0x0803A6B0
NAMES={0:'牧场',1:'牧场(冬)',2:'广场',3:'广场(冬)',4:'北矿石镇',5:'北矿石镇(冬)',
 6:'南矿石镇',7:'南矿石镇(冬)',8:'海滩',9:'海滩(冬)',10:'矮人森林',11:'矮人森林(冬)',
 12:'后山',13:'后山(冬)',14:'后山左侧',15:'后山左侧(冬)',16:'山顶',17:'山顶(冬)'}
hs=sorted(set(u32(TB+m*4) for m in range(52)))
def nxt(a):
    for b in hs:
        if b>a: return b
    return 0x0803A8C0
LM={}
for loc in range(52):
    h=u32(TB+loc*4); e=nxt(h); rets=[]
    i=h-0x08000000
    while i<e-0x08000000:
        w=rom[i]|(rom[i+1]<<8)
        if (w&0xF800)==0x2000: rets.append(w&0xFF)
        i+=2
    LM[loc]=rets
def code_of(a):
    o=a-0x08000000
    if rom[o:o+4]!=b'RIFF': return None
    size=u32(a+4); p=o+8+4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE': return rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return None
SIZE={0x13:2,0x14:2,0x17:2,0x18:5,0x19:5,0x1A:5,0x1B:5,0x1C:5,0x1D:5,0x1E:5,0x21:5,0x22:3,0x23:2,0x24:5}
WC={}
def warp_of(idx):
    if idx in WC: return WC[idx]
    a=u32(ST+idx*4); res=None
    if 0x08000000<=a<0x08000000+len(rom):
        c=code_of(a)
        if c and len(c)>=5:
            ops=c[4:]; i=0; stack=[]
            while i<len(ops):
                op=ops[i]&0x7F
                if op==0x23: stack.append(ops[i+1]); i+=2
                elif op==0x22: stack.append(struct.unpack_from('<H',ops,i+1)[0]); i+=3
                elif op==0x21:
                    v=struct.unpack_from('<I',ops,i+1)[0]
                    if v==0x16 and len(stack)>=3: res=tuple(stack[-3:]); break
                    stack=[]; i+=5
                else: i+=SIZE.get(op,1)
    WC[idx]=res; return res
rows=[]
for m in range(62):
    o=T+m*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    if not (4<=w<=400): continue
    td=u32(o+0x18); tm=u32(o+0x1C)
    mp=rom[tm-0x08000000:tm-0x08000000+w*h]
    cache={}
    pos={}
    for y in range(h):
        base=y*w
        for x in range(w):
            b=mp[base+x]
            a=cache.get(b)
            if a is None:
                a=u32(td+b*4); cache[b]=a
            if (a>>16)==0 and (a&0xFFFF) not in (0,1,2):
                pos.setdefault(a&0xFFFF,[]).append((x,y))
    for eid,ps in sorted(pos.items()):
        idx=eid//4
        wp=warp_of(idx)
        loc=wp[0] if wp else None
        rows.append((m,eid,idx,loc,LM.get(loc) if loc is not None else None,wp,ps[0],ps[-1],len(ps)))
L=['源地图\t地图名\t出口id\t/4\tloc\t目标地图\t落点\t范围\t格数']
for m,eid,idx,loc,tgt,wp,p0,p1,n in rows:
    tl=' / '.join('%d %s' % (t,NAMES.get(t,'?')) for t in tgt) if tgt else '?'
    L.append('%d\t%s\t0x%04X\t%d\t%s\t%s\t%s\t(%d,%d)-(%d,%d)\t%d' % (
        m,NAMES.get(m,'?'),eid,idx,loc if loc is not None else '?',tl,
        ('(%d,%d)'%(wp[1],wp[2])) if wp else '?',p0[0],p0[1],p1[0],p1[1],n))
open('D:/Gba/analysis/exits_all.tsv','w',encoding='utf-8').write(chr(10).join(L))
print('共 %d 条' % len(rows))
for r in rows:
    if r[0] in (0,1,4):
        print('  map %d  0x%04X -> #%-4d loc=%-3s %s  %s' % (r[0],r[1],r[2],r[3],r[4],r[5]))
