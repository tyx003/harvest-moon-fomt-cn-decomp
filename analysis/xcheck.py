
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x0803A6B0
hs=sorted(set(u32(TB+m*4) for m in range(52)))
def nxt(a):
    for b in hs:
        if b>a: return b
    return 0x0803A8C0
def handler_ret(m):
    h=u32(TB+m*4); e=nxt(h); out=[]
    i=h-0x08000000
    while i<e-0x08000000:
        w=rom[i]|(rom[i+1]<<8)
        if (w&0xF800)==0x2000: out.append(w&0xFF)
        i+=2
    return h,out
KNOWN={12:22,15:25,19:29,21:31}
print('loc  handler      返回     期望')
for m in (4,7,12,15,19,21):
    h,r=handler_ret(m)
    print(' %2d   0x%08X  %-10s %s' % (m,h,str([hex(x) for x in r]),KNOWN.get(m,'-')))
