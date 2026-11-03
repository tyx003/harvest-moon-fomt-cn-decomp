
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
for i in (0,5,29):
    o=T+i*0x28
    b=[]
    for k in range(6):
        p=u32(o+k*4); d,_,_=decompress.unpack(rom,p & 0x1FFFFFF); b.append(d)
    print('=== 地图 %d ===' % i)
    for blk in (1,2):
        d=b[blk]
        nz=[]
        for g in range(15):
            grp=d[g*32:(g+1)*32]
            nz.append(sum(1 for x in grp if x!=0))
        print('  block %d: 各组非零字节数 %s' % (blk, nz))
        print('             总非零 %d / %d' % (sum(nz), len(d)))
    print()
