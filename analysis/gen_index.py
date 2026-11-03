NAME={0:'Lillia',1:'Rick',2:'Popuri',3:'Barley',4:'May',5:'Saibara',6:'Gray',7:'Duke',8:'Manna',9:'Basil',10:'Anna',11:'Mary',12:'Thomas',13:'Harris',14:'Ellen',15:'Stu',16:'Jeff',17:'Sasha',18:'Karen',19:'Doctor',20:'Elli',21:'Carter',22:'Cliff',23:'Doug',24:'Ann',25:'Kai',26:'Gotz',27:'Zack',28:'Won',29:'Gourmet',30:'HarvestGoddess',31:'Kappa',32:'Van',33:'Ruby',34:'?'}
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def hm2(t):
    m=360+t; return '%d:%02d'%(m//60,m%60)
MAP={0:'母亲山',1:'海滨',2:'农场',3:'森林',4:'教堂后',5:'北矿石镇(过场)',6:'玫瑰广场',7:'南矿石镇',8:'母亲山顶',12:'教堂',14:'艾莲家',15:'杂货屋',16:'杂货屋楼上(杰夫家)',19:'医院',20:'医院2F',21:'达多的店/旅馆',24:'图书馆1F',25:'图书馆2F',29:'玩家家(婚后)'}
def mn(m): return MAP.get(m,'')
NPCS=[(0x08035890,0x080F2068),(0x080358F8,0x080F12DC),(0x0803595C,0x080F181C),(0x08035A98,0x080F7ED4),
      (0x08035B04,0x080F7A18),(0x08035B6C,0x080F7058),(0x08035BD4,0x080F6AF0),(0x08035C40,0x080F5BCC),
      (0x08035CA4,0x080F5F20),(0x08035D08,0x080F421C),(0x08035D74,0x080F4D9C),(0x08035DDC,0x080F45D0),
      (0x08035F18,0x080F5228),(0x08035F80,0x080F63A8),(0x08035FEC,0x080F2C14),(0x08036054,0x080F5A58),
      (0x080360BC,0x080F2C64),(0x08036124,0x080F3834),(0x0803618C,0x080F2E40),(0x080362C4,0x080F286C),
      (0x08036324,0x080F55F0),(0x08036460,0x080F6644),(0x080364C4,0x080F2354),(0x0803658C,0x080F3B4C),
      (0x080365F4,0x080F41D0),(0x08036658,0x080F3C38),(0x080367A4,0x080F6854),(0x0803680C,0x080F739C),
      (0x080368E0,0x080F261C),(0x080369DC,0x080F51D8),(0x08036A40,0),(0x08036AA0,0),(0x08036AFC,0),
      (0x08036B58,0x080F636C),(0x08036BC0,0x080F221C)]
def ents(sp):
    cnt=u16(sp); entp=u32(sp+4); o=[]
    for e in range(min(cnt,40)):
        ep=entp+e*8; t=u16(ep); pp=u32(ep+4)
        if not valid(pp): continue
        o.append((t, u16(pp+10)&0x3FF))
    return o
L=[]
L.append('='*100)
L.append(' 35 个 NPC 日程速查（一行一个 NPC）')
L.append(' 格式: #编号  套数  |  各日程的地图序列')
L.append(' 全天单图 = 该日程只有一个时段（整天待在同一张图）')
L.append('='*100)
for idx,(spawn,info) in enumerate(NPCS):
    nm = NAME.get(idx,'')
    if info==0:
        L.append('#%2d %-6s  无日程' % (idx,nm)); continue
    n=u32(info+4); arr=u32(info+8)
    parts=[]
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0: continue
        e=ents(sp)
        if len(e)==1:
            parts.append('[%d]全天m%d%s' % (si,e[0][1], ('('+mn(e[0][1])+')') if mn(e[0][1]) else ''))
        else:
            parts.append('[%d]%s' % (si, '→'.join('m%d'%m for _,m in e)))
    L.append('#%2d %-6s 0x%08X %d套 | %s' % (idx,nm,info,n,'  '.join(parts)))
open('D:/Gba/analysis/schedules_index.txt','w',encoding='utf-8').write(chr(10).join(L))
print(chr(10).join(L))