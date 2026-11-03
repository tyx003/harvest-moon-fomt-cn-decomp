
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
a=code_of(0x082E616C)   # -> map 25
b=code_of(0x082E6F5C)   # -> map 22
print('A(->25) 长度 %d   B(->22) 长度 %d' % (len(a),len(b)))
n=min(len(a),len(b))
diffs=[]
i=4
while i<n:
    if a[i]!=b[i]:
        j=i
        while j<n and a[j]!=b[j]: j+=1
        diffs.append((i,j))
        i=j
    else:
        i+=1
print('差异段 %d 处:' % len(diffs))
for s,e in diffs[:12]:
    print('   偏移 %5d-%5d (%3d 字节)' % (s,e,e-s))
    print('      A: %s' % a[s:min(e,s+32)].hex())
    print('      B: %s' % b[s:min(e,s+32)].hex())
