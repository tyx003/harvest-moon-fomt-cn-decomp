
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
ST=0x080F8230; TB=0x0803A6B0
hs=sorted(set(u32(TB+m*4) for m in range(52)))
def nxt(a):
    for b in hs:
        if b>a: return b
    return 0x0803A8C0
def loc2map(loc):
    if loc>51: return None
    h=u32(TB+loc*4); e=nxt(h); rets=[]
    i=h-0x08000000
    while i<e-0x08000000:
        w=rom[i]|(rom[i+1]<<8)
        if (w&0xF800)==0x2000: rets.append(w&0xFF)
        i+=2
    return rets
def code_of(a):
    o=a-0x08000000
    size=u32(a+4); p=o+8+4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE': return rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return None
SIZE={0x13:2,0x14:2,0x17:2,0x18:5,0x19:5,0x1A:5,0x1B:5,0x1C:5,0x1D:5,0x1E:5,0x21:5,0x22:3,0x23:2,0x24:5}
def warps(idx):
    a=u32(ST+idx*4); c=code_of(a)
    if not c: return []
    ops=c[4:]; args=[]; i=0; out=[]
    while i<len(ops):
        op=ops[i]&0x7F
        if op==0x23: args.append(ops[i+1]); i+=2
        elif op==0x22: args.append(u16(0x08000000+0)); args.append(struct.unpack_from('<H',ops,i+1)[0]); args.pop(0); i+=3
        elif op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]
            if v==0x16 and len(args)>=3: out.append(tuple(args[-3:]))
            args=[]; i+=5
        elif 0x18<=op<=0x1E: args=[]; i+=5
        else: i+=SIZE.get(op,1)
    return out
print('北矿石镇 三个出口:')
for name,pos,eid in (('上  ','x160-162, y0  ',0x0238),('左下','x10-15,  y87 ',0x05F4),('右下','x155-159,y87 ',0x05EC)):
    idx=eid//2
    a=u32(ST+idx*4)
    w=warps(idx)
    print('  %s  id=0x%04X  脚本#%d 0x%08X' % (name,eid,idx,a))
    if w:
        for loc,x,y in w:
            print('        SET_MAP loc=%d x=%d y=%d  -> 0x0803A638(%d) = %s' % (loc,x,y,loc,loc2map(loc)))
    else:
        print('        无 SET_MAP（纯对话/事件）')
