
import struct, collections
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
locs=collections.Counter()
pairs=[]
for idx in range(1,1329):
    a=u32(TB+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    c=code_of(a)
    if not c: continue
    ops=c[4:]
    i=ops.find(b'\x21\x16\x00\x00\x00')
    if i<0: continue
    seg=ops[max(0,i-11):i]
    # 前 11 字节: 000000 23 LL 22 xx 00 22 yy 00  -> LL 在偏移 4
    if len(seg)==11 and seg[3]==0x23:
        loc=seg[4]
        locs[loc]+=1
        pairs.append((idx,loc))
print('带 call 0x016 的脚本 %d 个' % len(pairs))
print('出现的 location 值: %s' % sorted(locs.items()))
