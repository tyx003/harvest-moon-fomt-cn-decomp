
import struct
from PIL import Image
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
for i in (0,5,29):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    td=u32(o+0x18); tm=u32(o+0x1C)
    img=Image.new('RGB',(w,h))
    px=img.load()
    for y in range(h):
        for x in range(w):
            idx=rom[tm-0x08000000+y*w+x]
            attr=struct.unpack_from('<I',rom,td-0x08000000+idx*4)[0]
            b1=(attr>>1)&1
            b0=attr&1
            if b1: px[x,y]=(255,60,60)      # bit1=1
            elif b0: px[x,y]=(60,120,255)   # bit0=1
            else: px[x,y]=(40,40,40)        # 全0
    img=img.resize((w*4,h*4),Image.NEAREST)
    img.save('D:/Gba/analysis/terrain_%02d.png'%i)
    print('地图 %d 写出 terrain_%02d.png (%dx%d)' % (i,i,w*4,h*4))
