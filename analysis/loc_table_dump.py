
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
rows=[]
for idx in range(1,1329):
    a=u32(TB+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    c=code_of(a)
    if not c: continue
    ops=c[4:]
    i=ops.find(b'\x21\x16\x00\x00\x00')
    if i<0: continue
    seg=ops[max(0,i-11):i]
    if len(seg)==11 and seg[3]==0x23:
        loc=seg[4]
        x=struct.unpack_from('<H',seg,6)[0]
        y=struct.unpack_from('<H',seg,9)[0] if len(seg)>=11 else 0
        rows.append((idx,loc,a,ops[5:7].hex()))
L=['脚本索引  事件id   location   脚本地址     备注']
L.append('-'*60)
for idx,loc,a,tail in rows:
    L.append('%4d      0x%04X   %3d (0x%02X)  0x%08X' % (idx,idx*2,loc,loc,a))
open('D:/Gba/analysis/location_table.txt','w',encoding='utf-8').write(chr(10).join(L))
print('写出 %d 行' % len(L))
print(chr(10).join(L[:20]))
