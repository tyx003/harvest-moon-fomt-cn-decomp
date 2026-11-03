
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
vals=[0x0238,0x05EC,0x05F4]
# 找一张表里同时出现这三个值（u16）
def u16(o): return struct.unpack_from('<H',rom,o)[0]
hits=[]
for base in range(0,len(rom)-0x400,2):
    s=set()
    for k in range(0,0x400,2):
        s.add(u16(base+k))
    if all(v in s for v in vals):
        hits.append(0x08000000+base)
print('同时含 0x0238/0x05EC/0x05F4 的 1KB 窗口: %d 处' % len(hits))
for h in hits[:10]: print('   0x%08X' % h)
# 看这三个值在 ROM 里的所有位置
def findv(v):
    out=[];i=0;pat=struct.pack('<H',v)
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
for v in vals:
    p=findv(v)
    print('0x%04X 出现 %d 次: %s' % (v,len(p),[hex(x) for x in p[:6]]))
