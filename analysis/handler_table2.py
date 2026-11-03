
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x0803A6B0
hs=sorted(set(u32(TB+m*4) for m in range(52)))
def nxt(a):
    for b in hs:
        if b>a: return b
    return 0x0803A8C0
print('地图  handler      长度  返回的地图号')
for m in range(52):
    h=u32(TB+m*4); e=nxt(h)
    ret=[]
    i=h-0x08000000
    while i < e-0x08000000:
        w=rom[i]|(rom[i+1]<<8)
        if (w&0xFF00)==0x2000: ret.append(w&0xFF)
        elif (w&0xF800)==0x2000: ret.append(w&0xFF)
        i+=2
    print(' %2d   0x%08X  %2d    %s' % (m,h,e-h,[hex(x) for x in ret]))
