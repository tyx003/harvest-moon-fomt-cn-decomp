
rom=open('D:/Gba/HMCN.gba','rb').read()
print('ROM 大小 0x%X' % len(rom))
# 找 >=64KB 的连续 0xFF 或 0x00 区域
runs=[]
i=0
N=len(rom)
while i<N:
    b=rom[i]
    if b in (0x00,0xFF):
        j=i
        while j<N and rom[j]==b:
            j+=1
        if j-i>=0x10000:
            runs.append((0x08000000+i,0x08000000+j-1,j-i,b))
        i=j
    else:
        i+=1
print('>=64KB 的连续填充区:')
for a,b_,ln,v in runs:
    print('  0x%08X - 0x%08X  %6.2f KB  填充=0x%02X' % (a,b_,ln/1024,v))
