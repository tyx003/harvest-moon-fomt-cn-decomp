
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
T=0x08105A24
def entry_ok(i):
    o=T+i*0x28
    if o+0x28>0x08000000+len(rom): return None
    p=[struct.unpack_from('<I',rom,o-0x08000000+k*4)[0] for k in range(6)]
    w=struct.unpack_from('<H',rom,o-0x08000000+0x20)[0]
    h=struct.unpack_from('<H',rom,o-0x08000000+0x22)[0]
    if not (8<=w<=256 and 8<=h<=256): return None
    ok=sum(1 for x in p if 0x08000000<=x<0x08000000+len(rom))
    if ok<5: return None
    return (i,w,h,p)
last=None
for i in range(0,200):
    r=entry_ok(i)
    if r: last=r
    elif i>0 and last and i-last[0]>3:
        print('连续有效条目到 %d 为止' % last[0])
        break
for i in range(60,last[0]+2):
    r=entry_ok(i)
    if r: print('  %3d: %3dx%-3d  %s' % (i,r[1],r[2],' '.join('0x%08X'%x for x in r[3])))
    else: print('  %3d: <无效>' % i)
