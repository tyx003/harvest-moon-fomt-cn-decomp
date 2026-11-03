
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
n=0
for i in range(3000):
    p=u32(TB+i*4)
    if p==0 and i<3: continue
    if 0x08000000<=p<0x08000000+len(rom) and p!=0:
        n=i+1
    else:
        break
print('表 0x%08X 有效条目 0..%d (共 %d)' % (TB,n-1,n))
print('前 10 项: %s' % ['0x%08X'%u32(TB+i*4) for i in range(10)])
print()
doors=[0x02D6,0x02D8,0x02DA,0x02DC,0x02DE,0x02E0,0x02E2,0x02E4,0x02E6,0x02E8,
       0x02EA,0x02EC,0x02EE,0x02F0,0x02F2,0x02F4,0x02F8,0x03DE,0x03E0,0x03E2,
       0x03E4,0x03E6,0x03E8,0x03EA,0x03EC,0x03EE]
for label,f in (('id/2',lambda v:v//2),('id',lambda v:v)):
    ok=0; tot=0
    samples=[]
    for dv in doors:
        idx=f(dv)
        tot+=1
        if 0<=idx<n:
            p=u32(TB+idx*4)
            if 0x08000000<=p<0x08000000+len(rom):
                ok+=1
                if len(samples)<5: samples.append('0x%04X->0x%08X'%(dv,p))
    print('%s 作为索引: %d/%d 命中  %s' % (label,ok,tot,samples))
