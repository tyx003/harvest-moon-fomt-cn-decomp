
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
a=u32(ST+379*4); c=code_of(a); ops=c[4:]
i=0; n13=0
while i<len(ops):
    op=ops[i]&0x7F
    if op==0x13:
        n13+=1
        if n13<=6:
            print('pushm @%d bytes=%s' % (i,ops[i:i+6].hex()))
        i+=5
    else:
        i={0x14:5,0x17:2,0x18:5,0x19:5,0x1A:5,0x1B:5,0x1C:5,0x1D:5,0x1E:5,0x21:5,0x22:3,0x23:2,0x24:5}.get(op,1)
print('脚本 #379 里 pushm 共 %d 次' % n13)
