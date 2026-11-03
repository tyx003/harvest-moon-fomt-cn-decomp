import struct, collections
rom = open('D:/Gba/HMCN.gba','rb').read()
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
B1=0x082B3DC8
print('id  +0  list_ent  ntiles  tile0  +8  pal')
for i in range(0,40):
    a=B1+i*16
    f=[u16(a+k*2) for k in range(6)]
    print('%3d %3d %8d %6d %6d %3d %3d' % (i,f[0],f[1],f[2],f[3],f[4],f[5]))
print()
print('按 +0 分组（同名组 = 同一角色？）')
cur=None; start=0
for i in range(184):
    v=u16(B1+i*16)
    if cur is None: cur=v; start=i
    elif v!=cur:
        print('  +0=%2d : id %3d..%3d (%d 个表情)' % (cur,start,i-1,i-start))
        cur=v; start=i
print('  +0=%2d : id %3d..183 (%d 个)' % (cur,start,184-start))