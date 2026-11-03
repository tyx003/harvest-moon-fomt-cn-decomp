
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
def code_of(addr):
    o=addr-0x08000000
    size=u32(addr+4); p=o+8+4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE': return rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return None
ops=code_of(u32(TB+372*4))[4:]
pat=b'\x21\x7c\x00\x00\x00'
i=0
while True:
    i=ops.find(pat,i)
    if i<0: break
    print('偏移 %d 前 16 字节: %s' % (i,ops[max(0,i-16):i].hex()))
    i+=1
