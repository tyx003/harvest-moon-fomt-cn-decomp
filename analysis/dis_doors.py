
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
FUNCS={0x002:'setActorPosition',0x016:'camera_016',0x017:'camera_017',0x019:'playBgm',0x01B:'playSong',
       0x01C:'stopAllSounds',0x01F:'talkBegin',0x020:'talkBegin2',0x021:'talkClose',
       0x022:'talkDisplay',0x023:'talkDisplay',0x03D:'func03D',0x03E:'func03E',0x03F:'func03F'}
OPS={0x00:'nop',0x01:'equ',0x02:'addequ',0x03:'subequ',0x04:'mulequ',0x05:'divequ',0x06:'modequ',
     0x07:'add',0x08:'sub',0x09:'mul',0x0A:'div',0x0B:'mod',0x0C:'and',0x0D:'or',
     0x0E:'inc',0x0F:'dec',0x10:'neg',0x11:'not',0x12:'cmp',0x15:'dup',0x16:'pop',0x1F:'bi',0x20:'end'}
def code_of(addr):
    o=addr-0x08000000
    size=u32(addr+4); p=o+8+4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE': return rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return None
def dis(ops,start,end):
    out=[]; i=start
    while i<end and i<len(ops):
        op=ops[i]&0x7F
        rel='（变量）' if ops[i]&0x80 else ''
        if op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]
            out.append('%4d: call 0x%03X %s' % (i,v,FUNCS.get(v,'')))
            i+=5
        elif op==0x22:
            v=struct.unpack_from('<H',ops,i+1)[0]
            out.append('%4d: push16 %d (0x%X)' % (i,v,v)); i+=3
        elif op==0x23:
            out.append('%4d: push8 %d (0x%X)' % (i,ops[i+1],ops[i+1])); i+=2
        elif op in (0x13,0x14,0x17):
            out.append('%4d: %s %d' % (i,OPS.get(op,'?'),ops[i+1])); i+=2
        elif 0x18<=op<=0x1E:
            v=struct.unpack_from('<I',ops,i+1)[0]
            out.append('%4d: %s -> %d' % (i,OPS.get(op,'b%d'%op),v)); i+=5
        elif op==0x24:
            out.append('%4d: select %d' % (i,ops[i+1])); i+=5
        else:
            out.append('%4d: %s' % (i,OPS.get(op,'op%02X'%op))); i+=1
    return out
for idx,label,lo,hi in ((373,'杂货屋->25',1030,1110),(374,'酒馆->22',1195,1285)):
    a=u32(TB+idx*4); ops=code_of(a)[4:]
    print('=== 索引 %d %s ===' % (idx,label))
    for line in dis(ops,lo,hi): print('  '+line)
    print()
