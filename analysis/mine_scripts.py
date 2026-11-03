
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
ST=0x080F8230
for idx in (89,92):
    a=u32(ST+idx*4); c=code_of(a)
    ops=c[4:]
    i=ops.find(b'\x21\x16\x00\x00\x00')
    print('脚本 #%d 0x%08X  call0x016@%d' % (idx,a,i))
    print('   前 24 字节: %s' % ops[max(0,i-24):i].hex())
    print()
