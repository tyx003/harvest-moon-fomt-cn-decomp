
import struct
rom=open('D:/Gba/Harvest Moon - Friends of Mineral Town (USA).gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def parts(addr):
    o=addr-0x08000000
    size=u32(addr+4); p=o+8; out={}
    if rom[p:p+4]!=b'SCR ': return out
    p+=4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        out[tag]=rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return out
s=parts(0x082E616C)
ops=s[b'CODE'][4:]
print('ops 长度 %d' % len(ops))
print('最后 200 字节:')
for k in range(max(0,len(ops)-200), len(ops), 32):
    print('  %4d: %s' % (k, ops[k:k+32].hex()))
print()
st=s.get(b'STR ',b'')
print('STR(%d): %s' % (len(st), st.hex()))
print('STR 文本:', ''.join(chr(c) if 32<=c<127 else '.' for c in st))
