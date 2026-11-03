
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
used=set()
for i in range(66):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    if not (4<=w<=400 and 4<=h<=400): continue
    td=u32(o+0x18); tm=u32(o+0x1C)
    if not (0x08000000<=td<0x08000000+len(rom)): continue
    mp=rom[tm-0x08000000:tm-0x08000000+w*h]
    seen=set()
    for b in mp: seen.add(b)
    for b in seen:
        a=u32(td+b*4)
        hi=a>>16
        if hi: used.add(hi)
print('地形里用到的事件 id: %d 个' % len(used))
print('范围 0x%04X - 0x%04X' % (min(used),max(used)))
# 找未使用的偶数 id（脚本索引 = id/2，需要 <= 2656）
free=[e for e in range(2,2658,2) if e not in used]
print()
print('未使用的偶数事件 id（前 30 个）:')
print([hex(x) for x in free[:30]])
print('总数 %d' % len(free))
open('D:/Gba/analysis/free_event_ids.txt','w',encoding='utf-8').write(chr(10).join('0x%04X (%d) script#%d' % (e,e,e//2) for e in free))
