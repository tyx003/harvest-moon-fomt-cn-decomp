
import struct, collections
rom=open('D:/Gba/Harvest Moon - Friends of Mineral Town (USA).gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F89D4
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
    if body.endswith(b'\x05\x00'): body=body[:-2]
    return ''.join(chr(c) if 32<=c<127 else '?' for c in body)
msgs=collections.OrderedDict()
ok=0; fail=0
for idx in range(1329):
    p=u32(TB+idx*4)
    if not (0x08000000<=p<0x08000000+len(rom)): fail+=1; continue
    s=parts(p)
    if not s: fail+=1; continue
    ok+=1
    t=text_of(s.get(b'STR ',b''))
    if t and len(t)>3:
        msgs.setdefault(t,[]).append(idx)
print('脚本总数 1329, 解析成功 %d, 失败 %d' % (ok,fail))
print('不同文本 %d 条' % len(msgs))
print()
for i,(t,idxs) in enumerate(list(msgs.items())[:60]):
    print('  [%3d] %-46r  索引 %s' % (i,t,idxs[:4]))
