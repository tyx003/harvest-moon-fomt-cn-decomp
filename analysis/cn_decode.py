
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
def parts(addr):
    o=addr-0x08000000
    size=u32(addr+4); p=o+8; out={}
    if rom[p:p+4]!=b'SCR ': return None
    p+=4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        out[tag]=rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return out
s=parts(u32(TB+2*4))
st=s[b'STR '][8:]
print('原始:', st.hex())
for enc in ('gbk','gb18030','big5','shift_jis','cp932','euc-kr'):
    try:
        print('%-10s -> %r' % (enc, st.decode(enc, errors='strict')))
    except Exception as e:
        print('%-10s -> 失败' % enc)
