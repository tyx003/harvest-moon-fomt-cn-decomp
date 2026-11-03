
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x0803A6B0
def ops_at(a, n=16):
    out=[]; i=a-0x08000000
    for _ in range(n):
        h=rom[i]|(rom[i+1]<<8)
        out.append(h); i+=2
    return out
print('地图  handler      返回的地图号')
L=[]
for m in range(52):
    h=u32(TB+m*4)
    hs=ops_at(h,10)
    ret=[x&0xFF for x in hs if (x&0xFF00)==0x2000]
    L.append((m,h,ret))
    print(' %2d   0x%08X   %s' % (m,h,[hex(x) for x in ret]))
open('D:/Gba/analysis/exit_handlers.txt','w',encoding='utf-8').write(
  chr(10).join('map %2d  handler 0x%08X  returns %s' % (m,h,[hex(x) for x in r]) for m,h,r in L))
