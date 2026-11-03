
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x0803F574
n=328
hs=[(k,u32(TB+k*4)) for k in range(n)]
valid=[(k,a) for k,a in hs if 0x0803EE00<=a<0x08046000]
print('有效处理函数 %d 个' % len(valid))
# 找每个 handler 到下一个 handler 之间的 0x6030(str r0,[r6]) 次数
addr_sorted=sorted(set(a for k,a in valid))
def next_addr(a):
    for b in addr_sorted:
        if b>a: return b
    return a+0x200
print('抽样: 每个函数弹出参数的次数')
for k,a in valid[:20]:
    end=next_addr(a)
    cnt=sum(1 for i in range(a-0x08000000,end-0x08000000,2) if (rom[i]|(rom[i+1]<<8))==0x6030)
    print('   [0x%03X] 0x%08X - 0x%08X  弹出 %d' % (k,a,end,cnt))
