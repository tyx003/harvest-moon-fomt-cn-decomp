
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
for i in (0,2,5,15,29):
    o=T+i*0x28
    print('=== 地图 %d  w=%d h=%d ===' % (i,u16(o+0x20),u16(o+0x22)))
    for k in range(6):
        p=u32(o+k*4)
        try:
            d,fmt,lad=decompress.unpack(rom,p & 0x1FFFFFF)
            print('  +0x%02X 0x%08X -> %6d 字节  fmt=%s  首16=%s' % (k*4,p,len(d),fmt,d[:16].hex()))
        except Exception as e:
            print('  +0x%02X 0x%08X -> 失败 %s' % (k*4,p,e))
    print()
