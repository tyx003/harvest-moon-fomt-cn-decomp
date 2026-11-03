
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
c16=0; c17=0; ex16=[]; ex17=[]
for idx in range(1,1329):
    a=u32(ST+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    c=code_of(a)
    if not c: continue
    ops=c[4:]
    n16=ops.count(b'\x21\x16\x00\x00\x00')
    n17=ops.count(b'\x21\x17\x00\x00\x00')
    if n16: c16+=1; ex16.append(idx)
    if n17: c17+=1; ex17.append(idx)
print('调用 0x016 的脚本: %d 个  (例 %s)' % (c16,ex16[:8]))
print('调用 0x017 的脚本: %d 个  (例 %s)' % (c17,ex17[:8]))
print()
for idx in (284,758,762,372,373,374):
    a=u32(ST+idx*4); c=code_of(a)
    if not c: continue
    ops=c[4:]
    print('  #%-4d  0x016 x%d   0x017 x%d' % (idx,ops.count(b'\x21\x16\x00\x00\x00'),ops.count(b'\x21\x17\x00\x00\x00')))
