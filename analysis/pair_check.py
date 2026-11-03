
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
def layer(i,k):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    p=u32(o+k*4)
    d,_,_=decompress.unpack(rom,p & 0x1FFFFFF)
    return w,h,d
print('成对比较（地面层 tile 差异率）:')
for a in range(0,62,2):
    b=a+1
    try:
        w1,h1,d1=layer(a,3); w2,h2,d2=layer(b,3)
    except Exception: continue
    if (w1,h1)!=(w2,h2): 
        print('  %2d vs %2d  尺寸不同 %dx%d / %dx%d' % (a,b,w1,h1,w2,h2)); continue
    n=w1*h1
    v1=struct.unpack_from('<%dH'%n,d1,0); v2=struct.unpack_from('<%dH'%n,d2,0)
    diff=sum(1 for x,y in zip(v1,v2) if x!=y)
    print('  %2d vs %2d  %dx%d  差异 %d/%d = %.1f%%' % (a,b,w1,h1,diff,n,100.0*diff/n))
