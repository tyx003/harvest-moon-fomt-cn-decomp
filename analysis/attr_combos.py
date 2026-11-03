
import struct, collections
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
combos=collections.Counter()
examples={}
for i in range(62):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    if not (4<=w<=400): continue
    td=u32(o+0x18); tm=u32(o+0x1C)
    if not (0x08000000<=td<0x08000000+len(rom)): continue
    mp=rom[tm-0x08000000:tm-0x08000000+w*h]
    seen=set(mp)
    for b in seen:
        a=u32(td+b*4)
        hi=a>>16; lo=a&0xFFFF
        key=(lo if lo in (0,1,2) else 'other', 'ev' if hi else 'noev')
        combos[key]+=1
        examples.setdefault(key,(i,hex(a)))
print('地形属性的组合分布 (低16, 高16):')
for k,v in sorted(combos.items(), key=lambda kv:-kv[1]):
    print('   %-14s 出现 %3d 次   例子 map %s attr=%s' % (str(k),v,examples[k][0],examples[k][1]))
