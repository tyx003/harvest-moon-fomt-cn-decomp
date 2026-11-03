
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def code_of(a):
    o=a-0x08000000
    size=u32(a+4); p=o+8+4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE': return rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return None
ST=0x080F8230
# 统计 pushm(0x13) 后面 4 字节的高位情况
hi=0; lo=0; samples=[]
for idx in range(1,1329):
    a=u32(ST+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    c=code_of(a)
    if not c: continue
    ops=c[4:]; i=0
    while i<len(ops):
        op=ops[i]&0x7F
        if op==0x13:
            v=struct.unpack_from('<I',ops,i+1)[0] if i+5<=len(ops) else None
            if v is not None:
                if v>0xFF: hi+=1; 
                else: lo+=1
                if len(samples)<8: samples.append((idx,i,v,ops[i:i+6].hex()))
            i+=5
        else:
            i={0x14:5,0x17:2,0x18:5,0x19:5,0x1A:5,0x1B:5,0x1C:5,0x1D:5,0x1E:5,0x21:5,0x22:3,0x23:2,0x24:5}.get(op,1)
print('pushm 操作数 > 0xFF 的: %d,  <=0xFF 的: %d' % (hi,lo))
print('样本:')
for s in samples: print('   #%d @%d val=%d bytes=%s' % s)
