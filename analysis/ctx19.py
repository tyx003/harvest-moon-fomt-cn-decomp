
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
c=code_of(0x082E616C); ops=c[4:]
pos=[]
i=0
while True:
    i=ops.find(b'\x19',i)
    if i<0: break
    pos.append(i); i+=1
for p in pos:
    lo=max(0,p-12); hi=min(len(ops),p+16)
    print('偏移 %4d: ...%s[19]%s...' % (p, ops[lo:p].hex(), ops[p+1:hi].hex()))
