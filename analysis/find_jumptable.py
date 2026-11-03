
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
N=len(rom)
def u32(o): return struct.unpack_from('<I',rom,o)[0]
runs=[]
i=0
while i<N-4:
    p=u32(i)
    if 0x08000000<=p<0x08000000+N:
        j=i; n=0
        while j<N-4:
            q=u32(j)
            if not (0x08000000<=q<0x08000000+N): break
            n+=1; j+=4
        if n>=0x80:
            runs.append((0x08000000+i,n,0x08000000+j))
        i=j
    else:
        i+=4
print('长度 >= 0x80 的连续指针表 %d 处:' % len(runs))
for a,n,end in runs[:12]:
    print('   0x%08X  项数 %4d  结束 0x%08X  首项 0x%08X' % (a,n,end,u32(a-0x08000000)))
