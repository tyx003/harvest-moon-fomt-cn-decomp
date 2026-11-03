
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
from PIL import Image
d=open('D:/Gba/mGBA-0.10.3-win64/BG Pal hospital.pal','rb').read()
G0=[((d[0x18+i*4]>>3)&0x1F)|(((d[0x18+i*4+1]>>3)&0x1F)<<5)|(((d[0x18+i*4+2]>>3)&0x1F)<<10) for i in range(16)]
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
i=5
o=T+i*0x28
w=u16(o+0x20); h=u16(o+0x22)
b=[]
for k in range(6):
    p=u32(o+k*4); x,_,_=decompress.unpack(rom,p & 0x1FFFFFF); b.append(x)
tiles=b[0]; mapal=[struct.unpack_from('<H',b[1],j*2)[0] for j in range(240)]
td=u32(o+0x18); tm=u32(o+0x1C)
mp=rom[tm-0x08000000:tm-0x08000000+w*h]
def col(c): return ((c&0x1F)<<3,((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3)
img=Image.new('RGB',(w*8,h*8),(0,0,0)); px=img.load()
for li,L in ((3,0),(4,1),(5,2)):
    vals=struct.unpack_from('<%dH'%(w*h), b[li], 0)
    for cy in range(h):
        for cx in range(w):
            v=vals[cy*w+cx]
            if v==0x03FF: continue
            ti=v&0x3FF; pl=(v>>12)&0xF; hf=(v>>10)&1; vf=(v>>11)&1
            base=ti*32
            for ty in range(8):
                for tx in range(8):
                    sx=7-tx if hf else tx; sy=7-ty if vf else ty
                    byte=tiles[base+sy*4+sx//2]
                    nib=(byte>>4) if (sx&1) else (byte&0xF)
                    if nib==0 and L>0: continue
                    c=G0[nib] if pl==0 else mapal[(pl-1)*16+nib]
                    px[cx*8+tx,cy*8+ty]=col(c)
# 叠加门标记
for y in range(h):
    for x in range(w):
        idx=mp[y*w+x]
        a=struct.unpack_from('<I',rom,td-0x08000000+idx*4)[0]
        hi=a>>16; lo=a&0xFFFF
        if hi!=0 and lo in (0,1):
            for dy in range(8):
                for dx in range(8):
                    px[x*8+dx,y*8+dy]=(255,40,40) if lo==1 else (255,200,0)
        elif hi==0 and lo not in (0,1,2):
            for dy in range(8):
                for dx in range(8):
                    px[x*8+dx,y*8+dy]=(40,255,40)
img.save('D:/Gba/analysis/maps3/town_doors.png')
print('ok %dx%d' % (w*8,h*8))
