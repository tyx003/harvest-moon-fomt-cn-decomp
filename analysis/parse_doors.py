
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
def parse_script(addr):
    o=addr-0x08000000
    if rom[o:o+4]!=b'RIFF': return None
    size=u32(addr+4)
    p=o+8
    if rom[p:p+4]!=b'SCR ': return None
    p+=4
    out={}
    while p < o+8+size:
        tag=rom[p:p+4].decode('latin1')
        ln=u32(0x08000000+p+4)
        data=rom[p+8:p+8+ln]
        out[tag]=data
        p+=8+ln
        if ln%2: p+=1
    return out
doors=[0x02D6,0x02D8,0x02DA,0x02DC,0x02DE,0x02E0,0x02E2,0x02E4]
for dv in doors:
    idx=dv//2
    a=u32(TB+idx*4)
    s=parse_script(a)
    if not s: 
        print('0x%04X 0x%08X 解析失败' % (dv,a)); continue
    cod=s.get('COD',b''); st=s.get('STR',b'')
    print('门 0x%04X  script 0x%08X' % (dv,a))
    print('   COD(%d): %s' % (len(cod),cod.hex()))
    print('   STR(%d): %s' % (len(st),st.hex()))
