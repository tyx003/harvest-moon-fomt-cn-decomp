
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
N=len(rom)
hits=[]
for base in range(0,N-200):
    if rom[base+19]==25 and rom[base+21]==22:
        seg=rom[base:base+66]
        ok=sum(1 for b in seg if b<66)
        if ok>=55:
            hits.append((0x08000000+base,ok,seg[:24].hex()))
print('u8 候选 %d 个:' % len(hits))
for a,ok,h in hits[:10]:
    print('   0x%08X  under66=%d/66  head=%s' % (a,ok,h))
print()
hits2=[]
for base in range(0,N-400,2):
    def v(k): return struct.unpack_from('<H',rom,base+k*2)[0]
    if v(19)==25 and v(21)==22:
        ok=sum(1 for k in range(66) if v(k)<200)
        if ok>=55: hits2.append((0x08000000+base,ok,[v(k) for k in range(10)]))
print('u16 候选 %d 个:' % len(hits2))
for a,ok,h in hits2[:10]:
    print('   0x%08X  under200=%d/66  head=%s' % (a,ok,h))
