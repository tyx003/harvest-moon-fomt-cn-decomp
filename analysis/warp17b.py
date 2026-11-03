
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def code_of(addr):
    o=addr-0x08000000
    size=u32(addr+4); p=o+8+4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE': return rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return None
ST=0x080F8230
pat=b'\x21\x17\x00\x00\x00'
found=[]
for idx in range(1,1329):
    a=u32(ST+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    c=code_of(a)
    if not c: continue
    ops=c[4:]
    i=0
    while True:
        i=ops.find(pat,i)
        if i<0: break
        back=ops[max(0,i-20):i]
        found.append((idx,i,back.hex()))
        i+=1
print('call 0x017 出现 %d 次' % len(found))
print('前 20 条，看前 20 字节里的 push:')
for idx,i,b in found[:20]:
    print('  #%-4d @%-4d  %s' % (idx,i,b))
