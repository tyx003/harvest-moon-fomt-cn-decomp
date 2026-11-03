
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
hits=[]
for idx in range(1,1329):
    a=u32(ST+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    c=code_of(a)
    if not c: continue
    ops=c[4:]; i=0; stack=[]
    while i<len(ops):
        op=ops[i]&0x7F
        if op==0x23: stack.append(ops[i+1]); i+=2
        elif op==0x22: stack.append(struct.unpack_from('<H',ops,i+1)[0]); i+=3
        elif op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]
            if v==0x17 and len(stack)>=3:
                first=stack[0]; last=stack[-1]
                if first==7 or last==7:
                    hits.append((idx,i,tuple(stack)))
            stack=[]; i+=5
        else:
            i+=SIZE.get(op,1)
print('loc=7 的 call 0x017: %d 条' % len(hits))
for h in hits: print('   #%-4d @%-4d stack=%s' % h)
print()
print('所有 0x017 的 stack 中第三个数（可能的 loc）分布:')
locs=set()
for idx in range(1,1329):
    a=u32(ST+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    c=code_of(a)
    if not c: continue
    ops=c[4:]; i=0; stack=[]
    while i<len(ops):
        op=ops[i]&0x7F
        if op==0x23: stack.append(ops[i+1]); i+=2
        elif op==0x22: stack.append(struct.unpack_from('<H',ops,i+1)[0]); i+=3
        elif op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]
            if v==0x17 and len(stack)>=3: locs.add(stack[-1])
            stack=[]; i+=5
        else: i+=SIZE.get(op,1)
print(sorted(locs))
