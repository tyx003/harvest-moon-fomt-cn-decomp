
import struct
rom=open('D:/Gba/Harvest Moon - Friends of Mineral Town (USA).gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F89D4
N=1329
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
def text_of(st):
    if not st or len(st)<8: return ''
    body=st[8:]
    # 去掉尾部 05 00
    if body.endswith(b'\x05\x00'): body=body[:-2]
    return ''.join(chr(c) if 32<=c<127 else '·' for c in body)
for idx,label in ((373,'杂货屋门 (->map25)'),(374,'酒馆门 (->map22)')):
    a=u32(TB+idx*4)
    s=parts(a)
    st=s.get(b'STR ',b'') if s else b''
    print('索引 %d  %s  脚本 0x%08X' % (idx,label,a))
    print('   STR 原始: %s' % st.hex())
    print('   文本: %r' % text_of(st))
    print()
