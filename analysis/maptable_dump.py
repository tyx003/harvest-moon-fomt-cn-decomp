
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
rows=[]
allp=[]
for i in range(64):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    if not (4<=w<=400 and 4<=h<=400): continue
    p=[u32(o+k*4) for k in range(6)]
    allp+=p
    rows.append((i,w,h,p))
print('地图表基址: 0x%08X  每条 0x%02X  共 %d 条' % (T,0x28,len(rows)))
print('表本身占用: 0x%08X - 0x%08X' % (T, T+len(rows)*0x28-1))
print('数据块地址范围: 0x%08X - 0x%08X' % (min(allp), max(p for p in allp if p)))
print()
print('前 12 张地图的 6 个块地址:')
for i,w,h,p in rows[:12]:
    print('  map %2d (%3dx%-3d):' % (i,w,h))
    names=['瓦片','调色板','调色板2','图层1','图层2','图层3']
    for k in range(6):
        print('      +0x%02X %-8s 0x%08X' % (k*4,names[k],p[k]))
