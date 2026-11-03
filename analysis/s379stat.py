
import struct, collections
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
SIZE={0x13:2,0x14:2,0x17:2,0x18:5,0x19:5,0x1A:5,0x1B:5,0x1C:5,0x1D:5,0x1E:5,0x21:5,0x22:3,0x23:2,0x24:5}
ST=0x080F8230
NAMES={0x006:'getActorFacing',0x016:'SET_MAP',0x002:'setActorPosition',0x033:'fadeOut',0x034:'fadeIn',
 0x03D:'var_read',0x03E:'var_write',0x01F:'talkBegin',0x020:'talkBegin2',0x021:'talkClose',
 0x022:'talkDisplay',0x023:'talkDisplay',0x024:'talkDisplay',0x019:'playBgm',0x01B:'playSong',
 0x00D:'setActorAnim',0x005:'setActorFacing',0x013:'opposite',0x014:'getActorLocation',
 0x017:'camera2',0x02D:'talkName',0x080:'x080',0x082:'x082',0x083:'x083',0x08A:'x08A',
 0x0F0:'xF0',0x07D:'x07D',0x134:'mineInit',0x02C:'x02C',0x02F:'x02F'}
for idx in (379,):
    a=u32(ST+idx*4); c=code_of(a); ops=c[4:]
    calls=collections.Counter(); nbr=0; i=0
    while i<len(ops):
        op=ops[i]&0x7F
        if op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]; calls[v]+=1; i+=5
        elif 0x18<=op<=0x1E: nbr+=1; i+=5
        else: i+=SIZE.get(op,1)
    print('脚本 #379  总 %d 字节  分支指令 %d 条' % (len(c),nbr))
    print('调用统计:')
    for v,n in calls.most_common():
        print('   0x%03X %-16s x%d' % (v,NAMES.get(v,''),n))
