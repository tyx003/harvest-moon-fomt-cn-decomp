
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
o=T+0*0x28
b=[]
for k in range(6):
    p=u32(o+k*4); d,_,_=decompress.unpack(rom,p & 0x1FFFFFF); b.append(d)
for blk,name in ((1,'+0x04'),(2,'+0x08')):
    pal=b[blk]
    print('%s 块（%d 字节 = %d 组）:' % (name,len(pal),len(pal)//32))
    for g in range(min(4,len(pal)//32)):
        cs=[struct.unpack_from('<H',pal,(g*16+j)*2)[0] for j in range(16)]
        rgbs=['(%d,%d,%d)'%((c&0x1F)<<3,((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3) for c in cs]
        print('  组%d: %s' % (g,' '.join(rgbs[12:16])))
    print()
print('田地瓦片用到索引 12,13,14')
print()
print('对比：两个块的 组1 索引12-15')
for blk,name in ((1,'+0x04'),(2,'+0x08')):
    pal=b[blk]
    cs=[struct.unpack_from('<H',pal,(1*16+j)*2)[0] for j in range(16)]
    print('  %s 组1: %s' % (name,' '.join('(%d,%d,%d)'%((c&0x1F)<<3,((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3) for c in cs[12:16])))
