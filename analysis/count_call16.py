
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
for idx,label in ((373,'杂货屋->25'),(374,'酒馆->22')):
    a=u32(TB+idx*4); ops=code_of(a)[4:]
    print('=== 索引 %d %s  ops=%d ===' % (idx,label,len(ops)))
    for fn in (0x016,0x017,0x002):
        pat=b'\x21'+struct.pack('<I',fn)
        pos=[]; i=0
        while True:
            i=ops.find(pat,i)
            if i<0: break
            pos.append(i); i+=1
        print('  call 0x%03X 出现 %d 次: %s' % (fn,len(pos),pos[:10]))
        for p in pos[:4]:
            lo=max(0,p-12)
            print('     偏移 %4d  前12字节: %s' % (p,ops[lo:p].hex()))
    print()
