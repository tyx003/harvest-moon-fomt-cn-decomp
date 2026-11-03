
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
for idx,label in ((373,'杂货屋门->25'),(374,'酒馆门->22')):
    a=u32(TB+idx*4)
    c=code_of(a); ops=c[4:]
    print('=== 索引 %d %s  脚本 0x%08X  ops=%d ===' % (idx,label,a,len(ops)))
    for pat,name in ((b'\x21\x02\x00\x00\x00','call 0x002 setActorPosition'),):
        i=0
        while True:
            i=ops.find(pat,i)
            if i<0: break
            lo=max(0,i-40)
            print('  偏移 %4d  %s' % (i,name))
            print('     前 40 字节: %s' % ops[lo:i].hex())
            print('     后 20 字节: %s' % ops[i:i+25].hex())
            i+=1
    print()
