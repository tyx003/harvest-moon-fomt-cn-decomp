
import sys, struct, os
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
from PIL import Image, ImageDraw
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
OUT='D:/Gba/analysis/maps'
os.makedirs(OUT,exist_ok=True)
NAMES={0:'mothers_hill',1:'beach',2:'farm',3:'forest',4:'church_rear',5:'north_town',6:'rose_square',
       7:'south_town',8:'hill_peak',15:'shop_interior',29:'player_house',58:'spring_mine'}
def blocks(i):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    b=[]
    for k in range(6):
        p=u32(o+k*4)
        try:
            d,_,_=decompress.unpack(rom,p & 0x1FFFFFF)
        except Exception:
            return None
        b.append(d)
    return w,h,b
def render(i):
    r=blocks(i)
    if not r: return None
    w,h,b=r
    if len(b[0])<1024*32 or len(b[3])<w*h*2: return None
    tiles=b[0]; pal=b[1]; tmap=b[3]
    img=Image.new('RGB',(w*8,h*8),(0,0,0))
    px=img.load()
    for cy in range(h):
        row=cy*w
        for cx in range(w):
            v=struct.unpack_from('<H',tmap,(row+cx)*2)[0]
            ti=v & 0x3FF; pl=(v>>12)&0xF
            hf=(v>>10)&1; vf=(v>>11)&1
            base=ti*32
            for ty in range(8):
                for tx in range(8):
                    sx = 7-tx if hf else tx
                    sy = 7-ty if vf else ty
                    byte=tiles[base+sy*4+sx//2]
                    nib=(byte>>4) if (sx&1) else (byte&0xF)
                    ci=pl*16+nib
                    if ci*2+1 < len(pal):
                        c=pal[ci*2]|(pal[ci*2+1]<<8)
                        px[cx*8+tx, cy*8+ty]=((c&0x1F)<<3,((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3)
    nm=NAMES.get(i,'')
    fn='%s/map_%02d%s.png'%(OUT,i,('_'+nm) if nm else '')
    img.save(fn)
    return img,fn,w,h
done=[]
for i in range(64):
    try:
        r=render(i)
        if r: done.append((i,)+r[1:])
    except Exception as e:
        pass
print('渲染成功 %d 张' % len(done))
# 总览图
COLS=8; CW=260; CH=180
rows=(len(done)+COLS-1)//COLS
sheet=Image.new('RGB',(COLS*CW, rows*CH),(30,30,40))
dr=ImageDraw.Draw(sheet)
for k,(i,fn,w,h) in enumerate(done):
    im=Image.open(fn)
    im.thumbnail((CW-8,CH-24))
    x=(k%COLS)*CW+4; y=(k//COLS)*CH+4
    sheet.paste(im,(x,y))
    dr.text((x,y+CH-20),'%d %dx%d %s'%(i,w,h,NAMES.get(i,'')),fill=(255,255,255))
sheet.save(OUT+'/_contact_sheet.png')
print('总览: %s' % (OUT+'/_contact_sheet.png'))
for i,fn,w,h in done:
    print('  %2d  %dx%d  %s' % (i,w,h,fn.split('/')[-1]))
