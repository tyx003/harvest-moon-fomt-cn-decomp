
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
tests=[(0x02D6,0x08517A8C),(0x02D8,0x08517AD0),(0x05F4,0x085997DC),(0x0238,0x0850A668)]
for dv,addr in tests:
    c=code_of(addr)
    ln=u32(0x08000000+addr-0x08000000+8+8)  # 首 4 字节
    print('门/出口 0x%04X  脚本 0x%08X  CODE 长度 %3d  首4字节 = %d  %s' % (dv,addr,len(c),struct.unpack_from('<I',c,0)[0],'OK' if struct.unpack_from('<I',c,0)[0]==len(c)-4 else 'NO'))
    print('    ops: %s' % c[4:40].hex())
