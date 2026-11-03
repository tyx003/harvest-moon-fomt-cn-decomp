
import sys, struct, collections
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
o=T+5*0x28
w=u16(o+0x20); h=u16(o+0x22)
b=[]
for k in range(6):
    p=u32(o+k*4)
    d,_,_=decompress.unpack(rom,p & 0x1FFFFFF)
    b.append(d)
print('地图 5: %dx%d' % (w,h))
names=['tiles','pal1','pal2','layer+0C','layer+10','layer+14']
for k in (3,4,5):
    d=b[k]
    vals=[struct.unpack_from('<H',d,i*2)[0] for i in range(w*h)]
    c=collections.Counter(vals)
    nz=sum(1 for v in vals if v!=0x03FF)
    print()
    print('%s: 不同值 %d 个, 非 0x03FF 的格子 %d/%d' % (names[k],len(c),nz,w*h))
    print('   最常见:', [(hex(v),n) for v,n in c.most_common(6)])
    print('   前 16 个:', [hex(v) for v in vals[:16]])
