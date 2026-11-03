import struct, json
d = open('D:/Gba/HMCN.gba','rb').read()
BASE = 0x105A24
lines = []
lines.append('# 地图描述表 dump  （由 analysis/map_dump.py 生成）')
lines.append('# 表基址 0x08105A24，记录 0x28 字节，共 62 条')
lines.append('#')
lines.append('# idx  rec_addr   width height  tiles      pal0       pal1       map0       map1       map2       extra0     extra1')
n = 0
while n < 62:
    o = BASE + n*0x28
    p = [struct.unpack_from('<I', d, o+k*4)[0] for k in range(8)]
    w,h = struct.unpack_from('<HH', d, o+0x20)
    lines.append('%3d  0x%08X  %5d %5d  %s' % (n, 0x08000000+o, w, h, ' '.join('%08X' % x for x in p)))
    n += 1
open('D:/Gba/analysis/map/maps.txt','w',encoding='utf-8').write(chr(10).join(lines))
print('wrote maps.txt', n, 'records')