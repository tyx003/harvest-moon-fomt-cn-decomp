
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
for idx in (370,371,372,373,374,375):
    a=u32(TB+idx*4)
    c=code_of(a)
    if not c: 
        print('  [%d] 0x%08X 解析失败' % (idx,a)); continue
    ops=c[4:]
    # 找 call 0x016 和它前面的 push8
    pat=b'\x21\x16\x00\x00\x00'
    i=ops.find(pat)
    loc=None
    if i>=0:
        # 往回找 23 XX  (push8)
        j=i-1
        # 结构: 23 loc, 22 lo,22 hi, 22 lo,22 hi, 21 16..
        seg=ops[max(0,i-10):i]
        loc=seg[1] if len(seg)>1 and seg[0]==0x23 else None
    print('  [%d] 脚本 0x%08X  ops=%4d  call0x16@%s  location=%s' % (idx,a,len(ops),i,loc))
