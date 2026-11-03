
import sys, struct, collections
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
d=open('D:/Gba/mGBA-0.10.3-win64/BG Pal hospital.pal','rb').read()
dump=[]
for i in range(256):
    o=0x18+i*4
    r,g,b=d[o],d[o+1],d[o+2]
    dump.append(((r>>3)&0x1F)|(((g>>3)&0x1F)<<5)|(((b>>3)&0x1F)<<10))
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
T=0x08105A24
o=T+29*0x28
for blk in (1,2):
    p=u32(o+blk*4)
    dd,_,_=decompress.unpack(rom,p & 0x1FFFFFF)
    rompal=[struct.unpack_from('<H',dd,j*2)[0] for j in range(240)]
    a=collections.Counter(x for x in dump if x)
    b=collections.Counter(x for x in rompal if x)
    common=sum((a & b).values())
    print('block+0x%02X: ROM 非零 %d 色, dump 非零 %d 色, 交集 %d' % (blk*4, sum(b.values()), sum(a.values()), common))
    print('   完全相同的颜色数: %d' % len(set(a)&set(b)))
# 也对比所有地图
best=[]
for i in range(64):
    oo=T+i*0x28
    for blk in (1,2):
        p=u32(oo+blk*4)
        try: dd,_,_=decompress.unpack(rom,p & 0x1FFFFFF)
        except: continue
        if len(dd)<480: continue
        rompal=[struct.unpack_from('<H',dd,j*2)[0] for j in range(240)]
        bb=collections.Counter(x for x in rompal if x)
        aa=collections.Counter(x for x in dump if x)
        common=sum((aa & bb).values())
        best.append((common,i,blk*4,len(set(aa)&set(bb))))
best.sort(reverse=True)
print()
print('最相似的地图调色板块:')
for c,i,off,n in best[:6]:
    print('   地图 %2d block+0x%02X  交集 %d 色, 相同颜色种类 %d' % (i,off,c,n))
