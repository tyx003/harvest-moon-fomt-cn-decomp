
import struct
rom=open('D:/Gba/Harvest Moon - Friends of Mineral Town (USA).gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105EDC
i=5
o=T+i*0x28
w=u16(o+0x20); h=u16(o+0x22)
td=u32(o+0x18); tm=u32(o+0x1C)
print('US 地图表 0x%08X  map %d = %dx%d' % (T,i,w,h))
print('  terrainData=0x%08X  terrainMap=0x%08X' % (td,tm))
x,y=107,18
idx=rom[tm-0x08000000+y*w+x]
attr=u32(td+idx*4)
print('  格子 (%d,%d) 索引=%d  attr=0x%08X' % (x,y,idx,attr))
print('  事件 id = 0x%04X   期望 0x02EA  %s' % (attr>>16, 'OK' if (attr>>16)==0x02EA else 'MISMATCH'))
# 脚本表
TB=0x082E616C-373*4
print()
print('脚本表基址推算 = 0x%08X' % TB)
p=u32(TB+373*4)
print('  table[373] = 0x%08X  期望 0x082E616C  %s' % (p,'OK' if p==0x082E616C else 'MISMATCH'))
# 解析脚本
def code_of(addr):
    o=addr-0x08000000
    size=u32(addr+4); p=o+8+4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE': return rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return None
c=code_of(0x082E616C)
if c:
    print()
    print('CODE 长度 %d, 首4字节 %d' % (len(c), u32(0x08000000+0x082E616C-0x08000000+16)))
    ops=c[4:]
    print('ops 前 60 字节: %s' % ops[:60].hex())
    # 找 25 / 0x19 出现位置
    print()
    print('ops 中出现 0x19 的位置:', [i for i,b in enumerate(ops[:80]) if b==0x19][:20])
