
import struct, collections
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
allids={}
for m in range(62):
    o=T+m*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    if not (4<=w<=400): continue
    td=u32(o+0x18); tm=u32(o+0x1C)
    mp=rom[tm-0x08000000:tm-0x08000000+w*h]
    for b in set(mp):
        a=u32(td+b*4); lo=a&0xFFFF
        if (a>>16)==0 and lo not in (0,1,2):
            allids.setdefault(lo,[]).append(m)
print('全部出口 id (共 %d 种):' % len(allids))
for k in sorted(allids):
    print('  0x%04X  hi=0x%02X lo=0x%02X  地图 %s' % (k,k>>8,k&0xFF,sorted(set(allids[k]))))
