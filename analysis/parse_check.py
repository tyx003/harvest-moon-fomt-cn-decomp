
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
def parts(addr):
    o=addr-0x08000000
    if rom[o:o+4]!=b'RIFF': return None
    size=u32(addr+4); p=o+8; out={}
    if rom[p:p+4]!=b'SCR ': return None
    p+=4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        out[tag]=rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return out
# 操作数长度: 总指令长度
SIZE={0x13:2,0x14:2,0x17:2,0x18:5,0x19:5,0x1A:5,0x1B:5,0x1C:5,0x1D:5,0x1E:5,0x21:5,0x22:3,0x23:2,0x24:5}
def parse_ok(ops):
    i=0
    while i<len(ops):
        op=ops[i]&0x7F
        n=SIZE.get(op,1)
        if i+n>len(ops): return False,i
        i+=n
    return (i==len(ops)),i
ok=0; bad=[]
for idx in range(1,1329):
    a=u32(TB+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    s=parts(a)
    if not s: continue
    c=s.get(b'CODE')
    if not c or len(c)<4: continue
    ops=c[4:]
    good,end=parse_ok(ops)
    if good: ok+=1
    else: bad.append((idx,len(ops),end,ops[end:end+8].hex() if end<len(ops) else ''))
print('解析完美到结尾的脚本: %d' % ok)
print('解析失败的: %d' % len(bad))
for t in bad[:8]: print('   索引 %d len=%d 停在 %d  剩余 %s' % t)
