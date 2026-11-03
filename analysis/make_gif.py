
import struct
from PIL import Image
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
        hf=(a1>>12)&1; vf=(a1>>13)&1
        pieces.append((x,y,w,h, tileStart+(a2&0x3FF), colStart+((a2>>12)&0xF), hf, vf))
    if not pieces: return None
    OX, OY = 24, 40
    W,H = 48, 64
    img = Image.new('RGBA',(W,H),(0,0,0,0)); px = img.load()
    for (dx,dy,w,h,tile,pal,hf,vf) in pieces:
        cols=[]
        for c in range(16):
            v = u16(D['palPool'] + pal*32 + c*2)
            cols.append(((v&0x1F)<<3, ((v>>5)&0x1F)<<3, ((v>>10)&0x1F)<<3))
        tw,th = w//8, h//8
        for k in range(tw*th):
            tx,ty = k%tw, k//tw
            stx = (tw-1-tx) if hf else tx
            sty = (th-1-ty) if vf else ty
            tb = D['tilePool'] + (tile+sty*tw+stx)*32
            if tb+32 > 0x08000000+len(rom): continue
            for yy in range(8):
                for xx in range(8):
                    sx = (7-xx) if hf else xx
                    sy = (7-yy) if vf else yy
                    bb = rom[tb-0x08000000+sy*4+(sx>>1)]
                    v = (bb>>4) if (sx&1) else (bb&0xF)
                    if v==0: continue
                    X = dx+OX+tx*8+xx; Y = dy+OY+ty*8+yy
                    if 0<=X<W and 0<=Y<H: px[X,Y]=cols[v]+(255,)
    return img
def make_gif(D, ai, path, scale=4, bg=(24,24,24)):
    ln, st = D['anims'][ai]
    imgs=[]; durs=[]
    maxw, maxh = 48, 64
    for k in range(ln):
        fr = u16(D['insPool'] + (st+k)*4)
        tm = u16(D['insPool'] + (st+k)*4 + 2)
        im = render(D, fr)
        if im is None: continue
        imgs.append(im); durs.append(max(30, tm*8))
        pass
    if not imgs: print('动画 %d 空'%ai); return
    frames=[]
    for im in imgs:
        canvas = Image.new('RGB',(maxw,maxh),bg)
        canvas.paste(im, ((maxw-im.width)//2, (maxh-im.height)//2), im)
        frames.append(canvas.resize((maxw*scale, maxh*scale), Image.NEAREST))
    frames[0].save(path, save_all=True, append_images=frames[1:], duration=durs, loop=0, disposal=1)
    print('保存 %s  动画 %d  %d 帧  %dx%d  延时 %s' % (path, ai, len(frames), maxw*scale, maxh*scale, durs))
D = parse(0x08311B84)
make_gif(D, 70, 'D:/Gba/analysis/anim_070.gif')
make_gif(D, 74, 'D:/Gba/analysis/anim_074.gif')
