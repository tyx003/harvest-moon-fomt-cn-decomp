
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
MAP='D:/Gba/analysis/glyph_map_ocr.csv'
TBL=0x77B76C
mapping={}
for line in open(MAP,encoding='utf-8-sig'):
    p=line.rstrip('\n').split(',')
    if p and p[0].isdigit() and len(p)>1 and p[1]:
        mapping[int(p[0])]=p[1]
def u16(o): return int.from_bytes(rom[o:o+2],'little')
def c2i(hi,lo):
    if 0x81<=hi<=0x9F: k=(hi-0x81)*189+(lo-0x40)
    elif 0xE0<=hi<=0xEA: k=(hi-0xC1)*189+(lo-0x40)
    else: return None
    if not (0<=k<7850): return None
    v=u16(TBL+k*2)
    return None if v==0xFFFF else v
def decode(data):
    out=[]; i=0
    while i<len(data):
        b=data[i]
        if b==0x05 and i+1<len(data) and data[i+1]==0x00: break
        if b==0x0D: out.append(' / '); i+=1; continue
        if b==0x0A: i+=1; continue
        if b<0x81:
            if 32<=b<127: out.append(chr(b))
            i+=1; continue
        if i+1>=len(data): break
        idx=c2i(b,data[i+1])
        out.append(mapping.get(idx,'?') if idx is not None else '?')
        i+=2
    return ''.join(out)
TB=0x080F8230
def parts(addr):
    o=addr-0x08000000
    size=struct.unpack_from('<I',rom,o+4)[0]; p=o+8; out={}
    if rom[p:p+4]!=b'SCR ': return None
    p+=4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=struct.unpack_from('<I',rom,p+4)[0]
        out[tag]=rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return out
L=[]
for idx,label in ((373,'杂货屋门 -> map25'),(374,'酒馆门 -> map22'),(1,'测试1'),(2,'测试2'),(3,'测试3'),(9,'测试9'),(10,'测试10'),(11,'测试11')):
    a=struct.unpack_from('<I',rom,TB+idx*4-0x08000000)[0]
    s=parts(a)
    st=s.get(b'STR ',b'') if s else b''
    txt=decode(st[8:]) if len(st)>8 else ''
    L.append('索引 %3d  %-16s  脚本 0x%08X' % (idx,label,a))
    L.append('   ' + (txt if txt else '(无文本)'))
    L.append('')
open('D:/Gba/analysis/cn_door_text.txt','w',encoding='utf-8').write(chr(10).join(L))
print('ok')
