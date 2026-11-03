
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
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
ST=0x080F8230
res=[]
for idx in range(1,1329):
    a=u32(ST+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    c=code_of(a)
    if not c or len(c)<5: continue
    ops=c[4:]; i=0; stack=[]
    while i<len(ops):
        op=ops[i]&0x7F
        if op==0x23: stack.append(ops[i+1]); i+=2
        elif op==0x22: stack.append(struct.unpack_from('<H',ops,i+1)[0]); i+=3
        elif op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]
            if v==0x16 and len(stack)>=3 and stack[-3]>51:
                res.append((idx,a,tuple(stack[-3:])))
            stack=[]; i+=5
        else: i+=SIZE.get(op,1)
print('call 0x016 且 loc > 51 的脚本: %d 条' % len(res))
for idx,a,args in res:
    print('   #%-4d 0x%08X  loc=%-4d x=%-5d y=%-5d' % (idx,a,args[0],args[1],args[2]))
