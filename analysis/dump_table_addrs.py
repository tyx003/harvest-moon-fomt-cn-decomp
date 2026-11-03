
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
L=[]
L.append('地图表基址: 0x%08X   条目数 64   每条 0x28 字节' % T)
L.append('表占用范围: 0x%08X - 0x%08X  (文件偏移 0x%06X - 0x%06X)' % (T, T+0x640-1, T-0x08000000, T-0x08000000+0x640-1))
L.append('')
L.append('取表项函数: 0x080A40D0   entry = 0x08105A24 + index * 0x28')
L.append('')
L.append('id  尺寸      +00瓦片     +04调色板   +08调色板2  +0C图层1    +10图层2    +14图层3')
L.append('-'*108)
mins=[]; maxs=[]
for i in range(64):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    if not (4<=w<=400 and 4<=h<=400): continue
    p=[u32(o+k*4) for k in range(6)]
    L.append('%2d  %3dx%-3d  %s' % (i,w,h,'  '.join('0x%08X'%x for x in p)))
    for x in p:
        if 0x08000000<=x<0x08000000+len(rom):
            mins.append(x); maxs.append(x)
L.append('')
L.append('全部有效数据块范围: 0x%08X - 0x%08X' % (min(mins), max(maxs)))
L.append('对应文件偏移:       0x%06X - 0x%06X' % (min(mins)-0x08000000, max(maxs)-0x08000000))
open('D:/Gba/analysis/map_table_addresses.txt','w',encoding='utf-8').write(chr(10).join(L))
print(chr(10).join(L[:14]))
print('...')
print(chr(10).join(L[-3:]))
