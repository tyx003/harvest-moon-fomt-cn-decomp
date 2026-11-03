
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
N=len(rom)
# 假设: exit_id/2 索引一张 u8 表, [284]=4 (北), [762]=7 (西南)
print('搜 u8 表: t[284]=4 且 t[762]=7')
hits=[]
for base in range(0,N-800):
    if rom[base+284]==4 and rom[base+762]==7:
        hits.append(0x08000000+base)
print('  候选 %d: %s' % (len(hits),[hex(x) for x in hits[:10]]))
print()
print('搜 u16 表: t[284]=4 且 t[762]=7')
hits2=[]
for base in range(0,N-1700,1):
    def v(k): return struct.unpack_from('<H',rom,base+k*2)[0] if base+k*2+1<N else -1
    if v(284)==4 and v(762)==7:
        hits2.append(0x08000000+base)
print('  候选 %d: %s' % (len(hits2),[hex(x) for x in hits2[:10]]))
