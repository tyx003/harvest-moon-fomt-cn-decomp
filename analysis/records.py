import struct
rom = open('D:/Gba/HMCN.gba','rb').read()
B1=0x082B3DC8; LISTS=0x082B494C; TILES=0x082B69B8; PALS=0x083111FC
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def rec(pid):
    a=B1+pid*16
    f=[u16(a+k*2) for k in range(6)]
    return dict(list_idx=f[0], list_ent=f[1], ntiles=f[2], tile0=f[3], f4=f[4], pal=f[5])
for pid in (26,31,87,117,0,4,9,14):
    r=rec(pid)
    print('id %3d: list_ent=%4d ntiles=%3d tile0=%5d pal=%2d  -> list=0x%08X tile=0x%08X pal=0x%08X' % (
        pid,r['list_ent'],r['ntiles'],r['tile0'],r['pal'],
        LISTS+r['list_ent']*8, TILES+r['tile0']*32, PALS+r['pal']*0x20))