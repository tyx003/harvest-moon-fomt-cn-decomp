
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
# 中文字模表
TBL=0x77B76C
mapping={}
for line in open('D:/Gba/analysis/glyph_map_ocr.csv',encoding='utf-8-sig'):
    p=line.rstrip(chr(10)).split(',')
    if p and p[0].isdigit() and len(p)>1 and p[1]: mapping[int(p[0])]=p[1]
def u16o(o): return int.from_bytes(rom[o:o+2],'little')
def c2i(hi,lo):
    if 0x81<=hi<=0x9F: k=(hi-0x81)*189+(lo-0x40)
    elif 0xE0<=hi<=0xEA: k=(hi-0xC1)*189+(lo-0x40)
    else: return None
    if not (0<=k<7850): return None
    v=u16o(TBL+k*2)
    return None if v==0xFFFF else v
def dec_text(data):
    out=[]; i=0
    while i<len(data):
        b=data[i]
        if b==0x05 and i+1<len(data) and data[i+1]==0: break
        if b==0x0D: out.append('/'); i+=1; continue
        if b==0x0A: i+=1; continue
        if b<0x81:
            if 32<=b<127: out.append(chr(b))
            i+=1; continue
        if i+1>=len(data): break
        idx=c2i(b,data[i+1])
        out.append(mapping.get(idx,'?') if idx is not None else '?')
        i+=2
    return ''.join(out)
FUNCS={0:'null0',1:'null1',2:'setActorPosition',3:'getActorX',4:'getActorY',5:'setActorFacing',
 6:'getActorFacing',7:'setActorUnk21',0xD:'setActorAnim',0xF:'disableActor',0x13:'opposite',
 0x14:'getActorLocation',0x16:'camera_016',0x17:'camera_017',0x18:'camera_018',
 0x19:'playBgm',0x1A:'stopBgm',0x1B:'playSong',0x1C:'stopAllSounds',0x1D:'stopBgmFaded',
 0x1E:'talkEnd',0x1F:'talkBegin',0x20:'talkBegin2',0x21:'talkClose',
 0x22:'talkDisplay',0x23:'talkDisplay',0x24:'talkDisplay',0x25:'talkDisplay',
 0x26:'talkDisplay',0x27:'talkDisplay',0x28:'talkDisplay',0x29:'talkDisplay',
 0x2D:'talk_02D',0x30:'talk_030',0x31:'talk_031',0x34:'func034',0x35:'func035',
 0x37:'func037',0x3E:'func03E',0x3F:'func03F',0x40:'func040',0x80:'func080',
 0x104:'func104',0x105:'func105',0x106:'func106',0x117:'func117'}
OPN={0:'nop',1:'equ',2:'addequ',3:'subequ',4:'mulequ',5:'divequ',6:'modequ',7:'add',8:'sub',9:'mul',
 0xA:'div',0xB:'mod',0xC:'and',0xD:'or',0xE:'inc',0xF:'dec',0x10:'neg',0x11:'not',0x12:'cmp',
 0x13:'pushm',0x14:'popm',0x15:'dup',0x16:'pop',0x17:'push',0x18:'b',0x19:'blt',0x1A:'ble',
 0x1B:'beq',0x1C:'bne',0x1D:'bge',0x1E:'bgt',0x1F:'bi',0x20:'end',0x21:'call',0x22:'push16',
 0x23:'push8',0x24:'select'}
SIZE={0x13:2,0x14:2,0x17:2,0x18:5,0x19:5,0x1A:5,0x1B:5,0x1C:5,0x1D:5,0x1E:5,0x21:5,0x22:3,0x23:2,0x24:5}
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
def dis(ops):
    L=[]; i=0
    while i<len(ops):
        op=ops[i]&0x7F; rel='*' if ops[i]&0x80 else ''
        n=SIZE.get(op,1)
        a=ops[i+1:i+n]
        if op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]
            L.append('%-6d call  0x%03X %s' % (i,v,FUNCS.get(v,'?')))
        elif op==0x22:
            v=struct.unpack_from('<H',ops,i+1)[0]; L.append('%-6d push16 %d%s' % (i,v,rel))
        elif op==0x23:
            L.append('%-6d push8  %d%s' % (i,ops[i+1],rel))
        elif op in (0x13,0x14,0x17):
            L.append('%-6d %-6s %d%s' % (i,OPN[op],ops[i+1],rel))
        elif 0x18<=op<=0x1E:
            v=struct.unpack_from('<I',ops,i+1)[0]; L.append('%-6d %-6s %d' % (i,OPN[op],v))
        elif op==0x24:
            L.append('%-6d select %d' % (i,ops[i+1]))
        else:
            L.append('%-6d %s' % (i,OPN.get(op,'?%02X'%op)))
        i+=n
    return L
out=[]
for idx in range(1,1329):
    a=u32(TB+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    s=parts(a)
    if not s: continue
    c=s.get(b'CODE'); st=s.get(b'STR ')
    if not c: continue
    out.append('='*78)
    out.append('脚本 #%-5d 事件 0x%04X   地址 0x%08X   CODE %d 字节' % (idx,idx*2,a,len(c)))
    out.append('='*78)
    if st and len(st)>8:
        out.append('[文本]')
        out.append('   ' + dec_text(st[8:]))
        out.append('')
    out.append('[字节码]')
    out.extend(dis(c[4:]))
    out.append('')
open('D:/Gba/analysis/events_all.txt','w',encoding='utf-8').write(chr(10).join(out))
print('写出 %d 行' % len(out))
