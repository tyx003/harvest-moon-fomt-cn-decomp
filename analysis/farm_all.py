
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
m=0
o=T+m*0x28
w=u16(o+0x20); h=u16(o+0x22)
td=u32(o+0x18); tm=u32(o+0x1C)
mp=rom[tm-0x08000000:tm-0x08000000+w*h]
print('地图 %d  %dx%d  全部特殊格:' % (m,w,h))
groups={}
for y in range(h):
    for x in range(w):
        b=mp[y*w+x]; a=u32(td+b*4)
        hi=a>>16; lo=a&0xFFFF
        if hi!=0: key=('事件0x%04X'%hi, 'lo=%d'%lo)
        elif lo not in (0,1,2): key=('出口0x%04X'%lo,'')
        else: continue
        groups.setdefault(key,[]).append((x,y))
for k,v in sorted(groups.items()):
    xs=[p[0] for p in v]; ys=[p[1] for p in v]
    print('  %s %s   %d 格  x %d-%d  y %d-%d' % (k[0],k[1],len(v),min(xs),max(xs),min(ys),max(ys)))
