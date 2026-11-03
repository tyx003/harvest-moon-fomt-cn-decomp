
rom=open('D:/Gba/HMCN.gba','rb').read()
hits=[]
for i in range(0x0A4000,0x0AE000,2):
    a=rom[i]|(rom[i+1]<<8)
    b=rom[i+2]|(rom[i+3]<<8)
    for r in range(8):
        if a==(0x0400|(r<<3)|r) and b==(0x0C00|(r<<3)|r):
            hits.append(0x08000000+i)
print('地图模块内 lsls#16+lsrs#16: %d 处' % len(hits))
for h in hits: print('   0x%08X' % h)
