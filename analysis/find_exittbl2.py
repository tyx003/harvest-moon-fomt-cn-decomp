
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def findv(v):
    out=[];i=0;pat=struct.pack('<H',v)
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(i); i+=1
    return out
vals=[0x0238,0x05EC,0x05F4]
ps={v:findv(v) for v in vals}
for v in vals:
    print('0x%04X 出现 %d 次' % (v,len(ps[v])))
# 找最近的簇
best=None
for a in ps[vals[0]]:
    for b in ps[vals[1]]:
        if abs(a-b)<0x800:
            for c in ps[vals[2]]:
                if abs(c-a)<0x800 and abs(c-b)<0x800:
                    span=max(a,b,c)-min(a,b,c)
                    if best is None or span<best[0]:
                        best=(span,min(a,b,c),sorted([a,b,c]))
print()
if best:
    print('最接近的一组: span=%d  起始 0x%08X' % (best[0],0x08000000+best[1]))
    print('位置: %s' % [hex(0x08000000+x) for x in best[2]])
else:
    print('没有 2KB 内同时出现的簇')
