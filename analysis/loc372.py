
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
for idx in (370,371,372,373,374,375):
    a=u32(TB+idx*4); ops=code_of(a)[4:]
    i=ops.find(b'\x21\x16\x00\x00\x00')
    if i<0: print('  [%d] 无 call 0x16' % idx); continue
    seg=ops[max(0,i-11):i]
    print('  [%d] 0x%08X  call0x16@%4d  前11字节: %s' % (idx,a,i,seg.hex()))
