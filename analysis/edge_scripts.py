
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
print('地图5 边缘出口 id 反查:')
for eid in (0x0238,0x05EC,0x05F4):
    for div in (2,1):
        idx=eid//div
        if idx>=1329: continue
        a=u32(TB+idx*4)
        if not (0x08000000<=a<0x08000000+len(rom)): continue
        c=code_of(a)
        if not c: continue
        ops=c[4:]
        hits=[]
        i=0
        while True:
            i=ops.find(b'\x21\x16\x00\x00\x00',i)
            if i<0: break
            seg=ops[max(0,i-11):i]
            loc=seg[4] if len(seg)==11 and seg[3]==0x23 else None
            hits.append((i,loc)); i+=1
        print('  id 0x%04X /%d -> 索引 %4d  脚本 0x%08X  ops=%4d  call0x16=%s' % (eid,div,idx,a,len(ops),hits[:3]))
