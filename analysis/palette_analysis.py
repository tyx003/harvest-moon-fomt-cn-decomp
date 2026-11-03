
import sys, struct, collections
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
for i in (0,5,29):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    b=[]
    for k in range(6):
        p=u32(o+k*4)
        d,_,_=decompress.unpack(rom,p & 0x1FFFFFF)
        b.append(d)
    print('=== 地图 %d (%dx%d) ===' % (i,w,h))
    for name,idx in (('地面',3),('物件',4),('顶层',5)):
        vals=[struct.unpack_from('<H',b[idx],j*2)[0] for j in range(w*h)]
        pal=collections.Counter((v>>12)&0xF for v in vals if v!=0x03FF)
        til=collections.Counter(v&0x3FF for v in vals if v!=0x03FF)
        print('  %s: 调色板分布 %s' % (name, sorted(pal.items())[:10]))
        print('        瓦片范围 %d..%d (%d 个不同)' % (min(til),max(til),len(til)))
    # 调色板本身
    pal=b[1]
    print('  调色板1 前 4 组:')
    for g in range(4):
        cols=[struct.unpack_from('<H',pal,(g*16+j)*2)[0] for j in range(4)]
        print('     组%d: %s' % (g,[hex(c) for c in cols]))
    print('  调色板长度 %d = %d 组' % (len(pal), len(pal)//32))
