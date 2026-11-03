
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
i=0
o=T+i*0x28
w=u16(o+0x20); h=u16(o+0x22)
b=[]
for k in range(6):
    p=u32(o+k*4); d,_,_=decompress.unpack(rom,p & 0x1FFFFFF); b.append(d)
pal=b[1]
for (cx,cy,label) in ((62,37,'青色田地'),(10,10,'橙色空地'),(50,10,'草地')):
    print('--- %s  cell(%d,%d) ---' % (label,cx,cy))
    for li,lname in ((3,'地面'),(4,'物件'),(5,'顶层')):
        v=struct.unpack_from('<H',b[li],(cy*w+cx)*2)[0]
        ti=v&0x3FF; pl=(v>>12)&0xF
        print('   %s: raw=0x%04X tile=%d pal=%d  flip=%d,%d' % (lname,v,ti,pl,(v>>10)&1,(v>>11)&1))
        if ti*32+32<=len(b[0]):
            cols=[struct.unpack_from('<H',b[0],0)[0]]
    v=struct.unpack_from('<H',b[3],(cy*w+cx)*2)[0]
    pl=(v>>12)&0xF
    cs=[struct.unpack_from('<H',pal,(pl*16+j)*2)[0] for j in range(8)]
    print('   调色板%d 颜色: %s' % (pl,[hex(c) for c in cs]))
    rgb=[(((c&0x1F)<<3),((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3) for c in cs]
    print('   换算RGB: %s' % (rgb,))
