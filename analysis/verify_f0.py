import struct
rom = open('D:/Gba/HMCN.gba','rb').read()
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
B1=0x082B3DC8; LISTS=0x082B494C
def pieces(ent):
    a=LISTS+ent*8; n=0; prev=-1
    while n<32:
        f1,f2,off,f4=struct.unpack_from('<4H',rom,a-0x08000000+n*8)
        if f4!=0: break
        if n and off<=prev: break
        prev=off; n+=1
    return n
match=0; mism=[]
for i in range(184):
    a=B1+i*16
    f0=u16(a); ent=u16(a+2)
    n=pieces(ent)
    if f0==n: match+=1
    else: mism.append((i,f0,n))
print('+0 == 分块数 的比例: %d/184' % match)
print('不一致的前 10:', mism[:10])