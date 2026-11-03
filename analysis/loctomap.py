
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x0803A6B0
hs=sorted(set(u32(TB+m*4) for m in range(52)))
def nxt(a):
    for b in hs:
        if b>a: return b
    return 0x0803A8C0
L=['location  handler      返回值      说明','-'*50]
for m in range(52):
    h=u32(TB+m*4); e=nxt(h); rets=[]
    i=h-0x08000000
    while i<e-0x08000000:
        w=rom[i]|(rom[i+1]<<8)
        if (w&0xF800)==0x2000: rets.append(w&0xFF)
        i+=2
    L.append('%4d      0x%08X   %-12s' % (m,h,str([hex(x) for x in rets])))
open('D:/Gba/analysis/loc_to_map.txt','w',encoding='utf-8').write(chr(10).join(L))
print(chr(10).join(L[:20]))
