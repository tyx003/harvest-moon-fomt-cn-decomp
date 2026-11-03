
import struct
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]

def parse(addr):
    p = addr
    animCount = u32(p); p += 4
    anims = [(u16(p+i*4), u16(p+i*4+2)) for i in range(animCount)]  # (len, start)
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

def render(D, fi):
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
    if W<=0 or H<=0 or W>256 or H>256: return None
    img = Image.new('RGB',(W,H),(0,0,0))
    px = img.load()
    for (dx,dy,w,h,tile,pal) in pieces:
        paladdr = D['palPool'] + pal*32
        if paladdr+32 > len(rom)+0x08000000: continue
        cols=[]
        for c in range(16):
            v = u16(paladdr+c*2)
            r=(v&0x1F)<<3; g=((v>>5)&0x1F)<<3; b=((v>>10)&0x1F)<<3
            cols.append((r,g,b))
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

def sheet(addr, out, nframes=48, cols=8, scale=4):
    D = parse(addr)
    imgs = []
    for fi in range(min(nframes, D['frameCount'])):
        im = render(D, fi)
        if im: imgs.append((fi, im))
    if not imgs: print('无内容'); return
    cw = max(im.width for _,im in imgs)
    ch = max(im.height for _,im in imgs)
    rows = (len(imgs)+cols-1)//cols
    W = cols*(cw*scale+8)+8; H = rows*(ch*scale+20)+8
    canvas = Image.new('RGB',(W,H),(32,32,32))
    dr = ImageDraw.Draw(canvas)
    for idx,(fi,im) in enumerate(imgs):
        cx = 8+(idx%cols)*(cw*scale+8); cy = 8+(idx//cols)*(ch*scale+20)
        big = im.resize((im.width*scale, im.height*scale), Image.NEAREST)
        canvas.paste(big,(cx,cy))
        dr.text((cx, cy+ch*scale+2), 'f%d'%fi, fill=(200,200,200))
    canvas.save(out)
    print('保存', out, canvas.size, '帧数', len(imgs))

sheet(0x08311B84, 'D:/Gba/analysis/sheet_chars.png', 72, 9, 3)
