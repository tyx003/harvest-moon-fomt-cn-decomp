
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
# 表能延伸到哪
n=0
while n<2000:
    p=u32(TB+n*4)
    if not (0x08000000<=p<0x08000000+len(rom)): break
    n+=1
print('表 0x%08X 连续有效条目: %d 个' % (TB,n))
print('前 8 项: %s' % [hex(u32(TB+i*4)) for i in range(8)])
print()
# 测试门 id
doors=[0x02D6,0x02D8,0x02DA,0x02DC,0x02DE,0x02E0,0x02E2,0x02E4,0x02E6,0x02E8,
       0x02EA,0x02EC,0x02EE,0x02F0,0x02F2,0x02F4,0x02F8,0x03DE,0x03E0,0x03E2,
       0x03E4,0x03E6,0x03E8,0x03EA,0x03EC,0x03EE]
print('按 id/2 作为索引查表:')
for dv in doors[:10]:
    idx=dv//2
    if idx<n:
        p=u32(TB+idx*4)
        ok='有效' if 0x08000000<=p<0x08000000+len(rom) else '无效'
        print('   门 id 0x%04X -> index %3d -> 0x%08X  %s' % (dv,idx,p,ok))
print()
print('按 id 直接作为索引查表:')
for dv in doors[:10]:
    if dv<n:
        p=u32(TB+dv*4)
        ok='有效' if 0x08000000<=p<0x08000000+len(rom) else '无效'
        print('   门 id 0x%04X -> index %3d -> 0x%08X  %s' % (dv,dv,p,ok))
