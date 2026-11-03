
rom=open('D:/Gba/HMCN.gba','rb').read()
# 在脚本引擎区找 mov pc, rX  (4687=r0, 468F=r1, 4697=r2, 469F=r3)
hits=[]
for i in range(0x03D000,0x040000,2):
    h=rom[i]|(rom[i+1]<<8)
    if h in (0x4687,0x468F,0x4697,0x469F):
        hits.append(0x08000000+i)
print('0x0803D000-0x08040000 内 mov pc 指令 %d 处:' % len(hits))
print([hex(x) for x in hits[:20]])
