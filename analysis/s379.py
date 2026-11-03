
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def code_of(a):
    o=a-0x08000000
    size=u32(a+4); p=o+8+4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE': return rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return None
FUNCS={0:'null0',1:'null1',2:'setActorPosition',3:'getActorX',4:'getActorY',5:'setActorFacing',
 6:'getActorFacing',0xD:'setActorAnim',0xF:'disableActor',0x13:'opposite',0x14:'getActorLocation',
 0x16:'SET_MAP',0x17:'camera2',0x19:'playBgm',0x1A:'stopBgm',0x1B:'playSong',0x1C:'stopAllSounds',
 0x1D:'stopBgmFaded',0x1E:'talkEnd',0x1F:'talkBegin',0x20:'talkBegin2',0x21:'talkClose',
 0x22:'talkDisplay',0x23:'talkDisplay',0x24:'talkDisplay',0x33:'fadeOut',0x34:'fadeIn',
 0x3D:'var_read',0x3E:'var_write',0x7D:'x7D',0x8A:'x8A',0xF0:'xF0',0x134:'mineInit'}
OPN={0:'nop',1:'equ',2:'addequ',3:'subequ',4:'mulequ',5:'divequ',6:'modequ',7:'add',8:'sub',9:'mul',
 0xA:'div',0xB:'mod',0xC:'and',0xD:'or',0xE:'inc',0xF:'dec',0x10:'neg',0x11:'not',0x12:'cmp',
 0x13:'pushm',0x14:'popm',0x15:'dup',0x16:'pop',0x17:'push',0x18:'b',0x19:'blt',0x1A:'ble',
 0x1B:'beq',0x1C:'bne',0x1D:'bge',0x1E:'bgt',0x1F:'bi',0x20:'end',0x21:'call',0x22:'push16',
 0x23:'push8',0x24:'select'}
SIZE={0x13:2,0x14:2,0x17:2,0x18:5,0x19:5,0x1A:5,0x1B:5,0x1C:5,0x1D:5,0x1E:5,0x21:5,0x22:3,0x23:2,0x24:5}
ST=0x080F8230
for idx in (379,):
    a=u32(ST+idx*4); c=code_of(a); ops=c[4:]
    print('脚本 #%d  事件 0x%04X  0x%08X  %d 字节' % (idx,idx*2,a,len(c)))
    print('-'*56)
    i=0
    while i<len(ops):
        op=ops[i]&0x7F; n=SIZE.get(op,1)
        if op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]
            print('%4d  call   0x%03X %s' % (i,v,FUNCS.get(v,'')))
        elif op==0x22: print('%4d  push16 %d' % (i,struct.unpack_from('<H',ops,i+1)[0]))
        elif op==0x23: print('%4d  push8  %d' % (i,ops[i+1]))
        elif op in (0x13,0x14,0x17): print('%4d  %-6s %d' % (i,OPN[op],ops[i+1]))
        elif 0x18<=op<=0x1E: print('%4d  %-6s -> %d' % (i,OPN[op],struct.unpack_from('<I',ops,i+1)[0]))
        elif op==0x24: print('%4d  select %d' % (i,ops[i+1]))
        else: print('%4d  %s' % (i,OPN.get(op,'?%02X'%op)))
        i+=n
