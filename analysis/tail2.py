
rom=open('D:/Gba/HMCN.gba','rb').read()
N=len(rom)
print('ROM 文件: %d 字节 = 0x%X' % (N,N))
print('地址范围: 0x08000000 - 0x%08X' % (0x08000000+N-1))
print()
# 从尾部找最后一个非 0xFF 字节
last=None
for i in range(N-1,-1,-1):
    if rom[i]!=0xFF:
        last=i; break
print('最后一个非 0xFF 字节: 文件偏移 0x%06X = 地址 0x%08X' % (last, 0x08000000+last))
print('之后到 ROM 结束: %d 字节 = %.2f KB' % (N-last-1, (N-last-1)/1024))
print()
print('尾段明细:')
print('  0x%08X - 0x087FFFFF   %6.2f KB  0xFF 填充（真正空闲）' % (0x08000000+last+1,(0x08000000+N-1-(0x08000000+last))/1024))
print()
# 统计整个 ROM 的填充比例
ff=rom.count(0xFF); z=rom.count(0x00)
print('全 ROM: 0xFF %d 字节 (%.1f%%), 0x00 %d 字节 (%.1f%%)' % (ff,100*ff/N,z,100*z/N))
