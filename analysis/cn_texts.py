
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
def parts(addr):
    o=addr-0x08000000
    if rom[o:o+4]!=b'RIFF': return None
    size=u32(addr+4); p=o+8
    out={}
    if rom[p:p+4]!=b'SCR ': return None
    p+=4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        out[tag]=rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return out
print('CN 脚本表 0x%08X 前几项的 STR:' % TB)
for idx in range(1,12):
    p=u32(TB+idx*4)
    s=parts(p)
    if not s:
        print('  [%d] 0x%08X 解析失败' % (idx,p)); continue
    st=s.get(b'STR ',b'')
    cod=s.get(b'CODE',b'')
    print('  [%d] 0x%08X  CODE=%d  STR(%d)=%s' % (idx,p,len(cod),len(st),st[8:8+40].hex() if len(st)>8 else ''))
