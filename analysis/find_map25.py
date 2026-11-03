
import struct
rom=open('D:/Gba/Harvest Moon - Friends of Mineral Town (USA).gba','rb').read()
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
c=code_of(0x082E616C)
ops=c[4:]
print('ops 总长 %d' % len(ops))
# 找 0x19 作为 u32 小端
for pat,name in ((b'\x19\x00\x00\x00','u32=25'),(b'\x19','byte 0x19')):
    pos=[]; i=0
    while True:
        i=ops.find(pat,i)
        if i<0: break
        pos.append(i); i+=1
    print('%s 出现 %d 次: %s' % (name,len(pos),pos[:12]))
print()
print('前 160 字节:')
for k in range(0,min(160,len(ops)),32):
    print('  %3d: %s' % (k, ops[k:k+32].hex()))
