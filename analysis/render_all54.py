
import struct
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def parse(addr):
    p = addr
    animCount = u32(p); p += 4
    anims = [(u16(p+i*4), u16(p+i*4+2)) for i in range(animCount)]
    p += animCount*4
    frameCount = u32(p); p += 4
    frames = [[u16(p+i*16+k*2) for k in range(8)] for i in range(frameCount)]
    p += frameCount*16
    oamCount = u32(p); p += 4; oamPool = p; p += oamCount*8
    tileCount = u32(p); p += 4; tilePool = p; p += tileCount*32
    palCount = u32(p); p += 4; palPool = p; p += palCount*32
    affCount = u32(p); p += 4; p += affCount*8
    insCount = u32(p); p += 4; insPool = p
    return dict(animCount=animCount, anims=anims, frameCount=frameCount, frames=frames,
                oamCount=oamCount, oamPool=oamPool, tileCount=tileCount, tilePool=tilePool,
                palCount=palCount, palPool=palPool, insCount=insCount, insPool=insPool)
SIZES = {(0,0):(8,8),(0,1):(16,16),(0,2):(32,32),(0,3):(64,64),
         (1,0):(16,8),(1,1):(32,8),(1,2):(32,16),(1,3):(64,32),
         (2,0):(8,16),(2,1):(8,32),(2,2):(16,32),(2,3):(32,64)}
def render(D, fi, maxsz=96):
    f = D['frames'][fi]
    oamLen, oamStart, tileLen, tileStart, colLen, colStart = f[0],f[1],f[2],f[3],f[4],f[5]
    pieces = []
    for i in range(oamLen):
        a = D['oamPool'] + (oamStart+i)*8
        a0,a1,a2 = u16(a),u16(a+2),u16(a+4)
        shape=(a0>>14)&3; size=(a1>>14)&3
        w,h = SIZES.get((shape,size),(0,0))
        if w==0: continue
        x = a1 & 0x1FF
        if x>=256: x-=512
        y = a0 & 0xFF
        if y>=128: y-=256
        pieces.append((x,y,w,h, tileStart+(a2&0x3FF), colStart+((a2>>12)&0xF)))
    if not pieces: return None
    x0=min(p[0] for p in pieces); y0=min(p[1] for p in pieces)
    x1=max(p[0]+p[2] for p in pieces); y1=max(p[1]+p[3] for p in pieces)
    W,H = x1-x0, y1-y0
    if W<=0 or H<=0 or W>maxsz or H>maxsz: return None
    img = Image.new('RGB',(W,H),(0,0,0)); px = img.load()
    for (dx,dy,w,h,tile,pal) in pieces:
        paladdr = D['palPool'] + pal*32
        cols=[]
        for c in range(16):
            v = u16(paladdr+c*2)
            cols.append(((v&0x1F)<<3, ((v>>5)&0x1F)<<3, ((v>>10)&0x1F)<<3))
        tw,th = w//8, h//8
        for k in range(tw*th):
            tx,ty = k%tw, k//tw
            tb = D['tilePool'] + (tile+k)*32
            if tb < 0x08000000 or tb+32 > 0x08000000+len(rom): continue
            for yy in range(8):
                for xx in range(8):
                    bb = rom[tb-0x08000000+yy*4+(xx>>1)]
                    v = (bb>>4) if (xx&1) else (bb&0xF)
                    if v==0: continue
                    X = dx-x0+tx*8+xx; Y = dy-y0+ty*8+yy
                    if 0<=X<W and 0<=Y<H: px[X,Y]=cols[v]
    return img
DEFS = [0x80E83AC,0x82AD1F0,0x82B3AE0,0x83ED1BC,0x83ED9FC,0x8479108,0x8480BDC,0x84A3678,0x84A4910,0x84A4E14,
0x84A4F3C,0x84A5068,0x84ABF08,0x84ACE34,0x84AD4D0,0x84ADBDC,0x84AE370,0x84AE488,0x84AF4E4,0x84AF5C8,
0x84B1FCC,0x84B3FAC,0x84B4FE0,0x84B7CA8,0x84BE2AC,0x84C0850,0x84C0FBC,0x84C1130,0x84C2E1C,0x84C3014,
0x84C30F8,0x84C339C,0x84C3764,0x84C3840,0x84C3FAC,0x84C4718,0x84C4E84,0x84C630C,0x84C65BC,0x84C6708,
0x84C6A70,0x84C6B4C,0x84D4CC4,0x84D5354,0x84D5868,0x84D668C,0x84D94D8,0x84D95B4,0x84D9690,0x84D977C,
0x84DA620,0x84DABB8,0x84DB100,0x84E07CC]
cells=[]
for a in DEFS:
    try:
        D = parse(a)
        im = render(D, 0)
        if im is None and D['frameCount']>1: im = render(D, 1)
        cells.append((a, D['animCount'], D['frameCount'], im))
    except Exception as e:
        cells.append((a, 0, 0, None))
scale=2; cw=ch=100
cols=9
rows=(len(cells)+cols-1)//cols
W=cols*(cw+6)+6; H=rows*(ch+18)+6
canvas=Image.new('RGB',(W,H),(40,40,40)); dr=ImageDraw.Draw(canvas)
for i,(a,ac,fc,im) in enumerate(cells):
    cx=6+(i%cols)*(cw+6); cy=6+(i//cols)*(ch+18)
    if im:
        big=im.resize((im.width*scale,im.height*scale),Image.NEAREST)
        if big.width>cw: big=im.resize((cw, max(1,int(im.height*cw/im.width))),Image.NEAREST)
        canvas.paste(big,(cx,cy))
    dr.text((cx,cy+ch-14),'0x%X'%(a&0xFFFFFF),fill=(220,220,120))
    dr.text((cx,cy+ch-6),'a%d f%d'%(ac,fc),fill=(150,200,150))
canvas.save('D:/Gba/analysis/sheet_all54.png')
print('saved', canvas.size)
