
rom=open('D:/Gba/HMCN.gba','rb').read()
# lsls rX,rX,#16 (0x0400|X<<3|X) 后跟 lsrs rX,rX,#16 (0x0C00|X<<3|X)
hits=[]
for i in range(0,0x0E7A40,2):
    a=rom[i]|(rom[i+1]<<8)
    b=rom[i+2]|(rom[i+3]<<8)
    for r in range(8):
        if a==(0x0400|(r<<3)|r) and b==(0x0C00|(r<<3)|r):
            hits.append(0x08000000+i)
print('lsls#16 + lsrs#16 (提取低16位) 共 %d 处' % len(hits))
for h in hits[:25]: print('   0x%08X' % h)
