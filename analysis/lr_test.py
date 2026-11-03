
import struct
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
D = 0x08311B84
ac = u32(D); frames = D + 4 + ac*4 + 4
fc = u32(frames - 4)
oamPool = frames + fc*16 + 4
tilePool = oamPool + u32(frames + fc*16)*8 + 4
palPool = tilePool + u32(tilePool - 4)*32 + 4
SIZES = {(0,0):(8,8),(0,1):(16,16),(0,2):(32,32),(0,3):(64,64),
         (1,0):(16,8),(1,1):(32,8),(1,2):(32,16),(1,3):(64,32),
         (2,0):(8,16),(2,1):(8,32),(2,2):(16,32),(2,3):(32,64)}
def render(fi):
    a = frames + fi*16
    f = [u16(a+k*2) for k in range(8)]
    pieces = []
    for i in range(f[0]):
        b = oamPool + (f[1]+i)*8
        a0,a1,a2 = u16(b),u16(b+2),u16(b+4)
        shape=(a0>>14)&3; size=(a1>>14)&3
        w,h = SIZES.get((shape,size),(0,0))
        if w==0: continue
        x = a1 & 0x1FF
        if x>=256: x-=512
        y = a0 & 0xFF
        if y>=128: y-=256
        pieces.append((x,y,w,h, f[3]+(a2&0x3FF), f[5]+((a2>>12)&0xF), (a1>>12)&1, (a1>>13)&1))
    OX,OY=24,40; W,H=48,64
    img = Image.new('RGBA',(W,H),(0,0,0,0)); px = img.load()
    for (dx,dy,w,h,tile,pal,hf,vf) in pieces:
        cols=[]
        for c in range(16):
            v = u16(palPool + pal*32 + c*2)
            cols.append(((v&0x1F)<<3, ((v>>5)&0x1F)<<3, ((v>>10)&0x1F)<<3))
        tw,th = w//8, h//8
        for k in range(tw*th):
            tx,ty = k%tw, k//tw
            stx = (tw-1-tx) if hf else tx
            sty = (th-1-ty) if vf else ty
            tb = tilePool + (tile+sty*tw+stx)*32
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
# 右向帧 414 和左向帧 411 对比
scale=5
out = Image.new('RGB',(48*scale*2+30, 64*scale+40),(24,24,24)); dr=ImageDraw.Draw(out)
a = render(411).resize((48*scale,64*scale), Image.NEAREST)
b = render(414).resize((48*scale,64*scale), Image.NEAREST)
out.paste(a,(10,10),a); out.paste(b,(48*scale+20,10),b)
dr.text((10, 64*scale+14), 'frame 411 (left)', fill=(200,200,120))
dr.text((48*scale+20, 64*scale+14), 'frame 414 (right, hflip)', fill=(120,230,120))
out.save('D:/Gba/analysis/left_right_compare.png')
print('saved')
