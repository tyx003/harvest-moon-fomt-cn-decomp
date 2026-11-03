
import struct
rom=open('D:/Gba/Harvest Moon - Friends of Mineral Town (USA).gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def parts(addr):
    o=addr-0x08000000
    size=u32(addr+4); p=o+8; out={}
    if rom[p:p+4]!=b'SCR ': return out
    p+=4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        out[tag]=rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return out
ops=parts(0x082E616C)[b'CODE'][4:]
for pat,name in ((b'\x23\x19','push u8 25'),(b'\x21\x19\x00\x00\x00','push u32 25'),(b'\x23\x18','push u8 24'),(b'\x23\x1a','push u8 26')):
    pos=[]; i=0
    while True:
        i=ops.find(pat,i)
        if i<0: break
        pos.append(i); i+=1
    print('%-14s 出现 %d 次 %s' % (name,len(pos),pos[:8]))
print()
# 统计所有 23 XX 的 XX 值分布
import collections
c=collections.Counter()
i=0
while i<len(ops)-1:
    if ops[i]==0x23:
        c[ops[i+1]]+=1
        i+=2
    else:
        i+=1
print('0x23 的参数值分布（前 20）:', c.most_common(20))
