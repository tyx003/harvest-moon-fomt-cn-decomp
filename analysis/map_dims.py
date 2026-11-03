import struct, collections
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
known={0:'母亲山',1:'海滨',2:'农场',3:'森林',4:'教堂后',5:'北矿石镇',6:'玫瑰广场',7:'南矿石镇',8:'山顶',15:'商店内部',0x1D:'玩家家',0x3A:'泉矿'}
print('地图表（0x08105A24 起，每条 0x28）:')
print('  id   宽 x 高    面积      已知')
for i in range(64):
    o=T+i*0x28-0x08000000
    if o+0x28>len(rom): break
    w=u16(T+i*0x28+0x20); h=u16(T+i*0x28+0x22)
    if w==0 or h==0 or w>600 or h>600: continue
    print('  %3d  %3d x %-3d  %-8d  %s' % (i,w,h,w*h,known.get(i,'')))