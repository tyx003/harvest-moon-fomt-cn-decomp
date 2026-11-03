
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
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
ST=0x080F8230
res=[]
for idx in range(1,1329):
    a=u32(ST+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    c=code_of(a)
    if not c: continue
    ops=c[4:]; args=[]; i=0
    while i<len(ops):
        op=ops[i]&0x7F
        if op==0x23: args.append(ops[i+1]); i+=2
        elif op==0x22: args.append(struct.unpack_from('<H',ops,i+1)[0]); i+=3
        elif op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]
            if v==0x17 and len(args)>=3: res.append((idx,tuple(args[-3:])))
            args=[]; i+=5
        elif 0x18<=op<=0x1E: args=[]; i+=5
        else: i+=SIZE.get(op,1)
print('call 0x017 的记录 %d 条' % len(res))
print('loc 值分布: %s' % sorted({r[1][0] for r in res}))
print()
print('loc=7 的:')
for idx,a in res:
    if a[0]==7: print('   #%-4d  loc=%d x=%d y=%d' % (idx,a[0],a[1],a[2]))
