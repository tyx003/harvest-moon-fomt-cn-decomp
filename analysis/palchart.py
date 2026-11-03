
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
from PIL import Image, ImageDraw
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
o=T+0*0x28
b=[]
for k in range(6):
    p=u32(o+k*4); d,_,_=decompress.unpack(rom,p & 0x1FFFFFF); b.append(d)
CW,CH=42,24
img=Image.new('RGB',(16*CW+120, 15*CH*2+60),(20,20,28))
dr=ImageDraw.Draw(img)
y0=24
for bi,(blk,title) in enumerate(((1,'block +0x04'),(2,'block +0x08'))):
    pal=b[blk]
    top=y0+bi*(15*CH+24)
    dr.text((6,top-16),title,fill=(255,255,150))
    for g in range(15):
        dr.text((6,top+g*CH+5),'bank %d'%g,fill=(200,200,200))
        for j in range(16):
            c=pal[g*32+j*2]|(pal[g*32+j*2+1]<<8)
            rgb=((c&0x1F)<<3,((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3)
            x=100+j*CW; y=top+g*CH
            dr.rectangle([x,y,x+CW-2,y+CH-2],fill=rgb,outline=(60,60,70))
        dr.text((100+16*CW+6,top+g*CH+5),'%02X'%g,fill=(120,120,120))
img.save('D:/Gba/analysis/palette_chart_map0.png')
print('ok', img.size)
