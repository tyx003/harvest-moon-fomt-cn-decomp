
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
exits=[0x0238,0x05EC,0x05F4]
print('边缘出口 id 查脚本表 0x%08X:' % TB)
for v in exits:
    for label,idx in (('id/2',v//2),('id',v)):
        p=u32(TB+idx*4) if idx*4<0x4000 else 0
        ok='有效' if 0x08000000<=p<0x08000000+len(rom) else '无效'
        print('   0x%04X  %s -> index %4d -> 0x%08X  %s' % (v,label,idx,p,ok))
print()
# 也看看表里所有靠近 0x0851xxxx 的脚本分布
cnt=0
for i in range(1329):
    p=u32(TB+i*4)
    if 0x08000000<=p<0x08000000+len(rom):
        cnt+=1
print('脚本表有效项: %d / 1329' % cnt)
# 检查 0x0238/2=284, 0x05EC/2=758 附近的项
for i in (282,283,284,285,286,756,757,758,759,760,761,762,763):
    print('   [%4d] = 0x%08X' % (i,u32(TB+i*4)))
