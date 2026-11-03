
import struct, subprocess, re
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x0803ED74
handlers=[u32(TB+i*4) for i in range(0x25)]
# 扫描 0x0803ED80-0x0803F460 里所有 "str r0,[r5,#8]" (0x60A8) 的前一条
res={}
for i in range(0x03ED80,0x03F460,2):
    h=rom[i]|(rom[i+1]<<8)
    if h==0x60A8:
        prev=rom[i-2]|(rom[i-1]<<8)
        inc=None
        if (prev&0xFF00)==0x3000: inc=prev&0xFF
        elif (prev&0xFF00)==0x3800: inc=-(prev&0xFF)   # subs
        res[0x08000000+i]=(inc,prev)
print('找到 %d 处 pc 写回' % len(res))
# 把 handler 按地址排序，给每个 handler 找它区间内的 pc 写回
hs=sorted(enumerate(handlers), key=lambda kv: kv[1])
bounds=[]
for k,(op,addr) in enumerate(hs):
    nxt=hs[k+1][1] if k+1<len(hs) else 0x0803F460
    bounds.append((op,addr,nxt))
print()
print('opcode  处理函数     pc增量')
for op,addr,nxt in bounds:
    incs=[(a,v) for a,v in res.items() if addr<=a<nxt]
    s=', '.join('%s->%s' % (hex(a), v[0]) for a,v in sorted(incs)) if incs else '?'
    print('  0x%02X   0x%08X   %s' % (op,addr,s))
