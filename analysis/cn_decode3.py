
import struct, unicodedata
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
def clean(t):
    out=[]
    for ch in t:
        o=ord(ch)
        if o<0x20: out.append('[%02X]'%o)
        else: out.append(ch)
    return ''.join(out)
lines=[]
for idx in range(1,24):
    p=u32(TB+idx*4)
    s=parts(p)
    if not s: continue
    st=s.get(b'STR ',b'')
    if len(st)<=8: continue
    body=st[8:]
    if body.endswith(b'\x05\x00'): body=body[:-2]
    got=None
    for enc in ('gbk','cp932'):
        try:
            got=(enc,body.decode(enc))
            break
        except Exception: pass
    if got: lines.append('[%d] (%s) %s' % (idx,got[0],clean(got[1])))
    else: lines.append('[%d] FAIL %s' % (idx,body.hex()))
open('D:/Gba/analysis/cn_script_text.txt','w',encoding='utf-8').write(chr(10).join(lines))
print('ok')
