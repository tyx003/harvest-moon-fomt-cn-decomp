
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress as D
rom=open('D:/Gba/HMCN.gba','rb').read()
# 扫描压缩块：找 0x70 标记 + 24 位大小
found=[]
i=0
N=len(rom)
while i < N-4:
    if rom[i]==0x70 and i>=0:
        size = rom[i+1] | (rom[i+2]<<8) | (rom[i+3]<<16)
        if 64 <= size <= 0x8000:
            try:
                out = D.unpack(rom, i)
                if len(out)==size:
                    found.append((i,size))
                    i += 4+len(out)//2 + 8
                    continue
            except Exception:
                pass
    i+=1
print('找到压缩块 %d 个' % len(found))
from collections import Counter
c=Counter(s for _,s in found)
print('解压大小分布 (前20):')
for s,n in sorted(c.items(), key=lambda kv:-kv[1])[:20]:
    print('   %6d 字节  x%d' % (s,n))
print()
print('前10个块:')
for off,size in found[:10]:
    print('   0x%08X  ->  %d 字节' % (0x08000000+off, size))
