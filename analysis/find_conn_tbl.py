
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
N=len(rom)
def u32(o): return struct.unpack_from('<I',rom,o)[0]
print('搜 4 字节记录表: record[1524]&0x3FF==7 且 record[568]&0x3FF==4')
hits=[]
for B in range(0,N-1600):
    try:
        a=u32(B+1524); b=u32(B+568)
    except: continue
    if (a&0x3FF)==7 and (b&0x3FF)==4:
        hits.append(0x08000000+B)
print('候选 %d 个:' % len(hits))
for h in hits[:20]: print('   0x%08X' % h)
print()
print('再收紧: 南镇 4 个连续记录的 loc 应该相同')
h2=[]
for B in range(0,N-2400):
    ok=True
    for off in (0x830,0x834,0x838,0x83C):
        if (u32(B+off)&0x3FF)!=6 and (u32(B+off)&0x3FF)!=7: ok=False; break
    if not ok: continue
    if (u32(B+1524)&0x3FF)==7 and (u32(B+568)&0x3FF)==4:
        h2.append(0x08000000+B)
print('收紧后 %d 个: %s' % (len(h2),[hex(x) for x in h2[:10]]))
