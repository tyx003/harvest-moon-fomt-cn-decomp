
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
A=code_of(0x082E616C)[4:]   # ->25
B=code_of(0x082E6F5C)[4:]   # ->22
def find(ops,val):
    pat=bytes([0x80|(val&0xFF)])+struct.pack('<I',val)
    out=[]; i=0
    while True:
        i=ops.find(pat,i)
        if i<0: break
        out.append(i); i+=1
    return out
for name,ops,val in (('A->25',A,25),('B->22',B,22)):
    p=find(ops,val)
    print('%s  5字节操作数 %d: %d 处 %s' % (name,val,len(p),p[:6]))
    # 也找 0x99/0x96 附近
print()
# 直接看两条脚本中 A 有 B 没有的 5 字节 u32 值（数值集合差）
def u32set(ops):
    s=set()
    i=0
    while i<len(ops)-4:
        if ops[i]&0x80:
            s.add(struct.unpack_from('<I',ops,i+1)[0]); i+=5
        else:
            i+=1
    return s
sa=u32set(A); sb=u32set(B)
print('A 中带bit7的u32值数量 %d, B 中 %d' % (len(sa),len(sb)))
print('只在 A:', sorted(sa-sb)[:15])
print('只在 B:', sorted(sb-sa)[:15])
print('A 里有 25 吗:', 25 in sa, ' B 里有 22 吗:', 22 in sb)
