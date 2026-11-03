
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
print('ROM 大小: %d 字节 (0x%X) = %.1f MB' % (len(rom),len(rom),len(rom)/1024/1024))
print('地址空间: 0x08000000 + 0x%X = 0x%08X' % (len(rom), 0x08000000+len(rom)))
# 最后地图块之后的内容
start=0x084A3550-0x08000000
tail=rom[start:]
print()
print('从 0x084A3550 到结尾: %d 字节 (%.2f MB)' % (len(tail), len(tail)/1024/1024))
# 找非 0xFF/0x00 的区间
nz=[]
i=0
while i<len(tail):
    if tail[i] not in (0x00,0xFF):
        nz.append(i); i+=64
    else:
        i+=1
print('非空数据出现的次数(采样): %d' % len(nz))
if nz:
    print('第一个非空位置: 0x%08X' % (0x084A3550+nz[0]))
    print('最后一个非空位置: 0x%08X' % (0x084A3550+nz[-1]))
# 统计 FF 填充
ff=tail.count(0xFF); z=tail.count(0x00)
print('尾部 0xFF 字节: %d, 0x00 字节: %d, 其他: %d' % (ff,z,len(tail)-ff-z))
print()
print('最后 32 字节:', rom[-32:].hex())
