import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def ents(sp):
    cnt=u16(sp); entp=u32(sp+4); o=[]
    for e in range(min(cnt,40)):
        ep=entp+e*8; t=u16(ep); pp=u32(ep+4)
        if not valid(pp): continue
        o.append((t, u16(pp+10)&0x3FF))
    return o
NPCS=[(0,0x080F2068),(1,0x080F12DC),(2,0x080F181C),(3,0x080F7ED4),(4,0x080F7A18),(5,0x080F7058),
      (6,0x080F6AF0),(7,0x080F5BCC),(8,0x080F5F20),(9,0x080F421C),(10,0x080F4D9C),(11,0x080F45D0),
      (12,0x080F5228),(13,0x080F63A8),(14,0x080F2C14),(15,0x080F5A58),(16,0x080F2C64),(17,0x080F3834),
      (18,0x080F2E40),(19,0x080F286C),(20,0x080F55F0),(21,0x080F6644),(22,0x080F2354),(23,0x080F3B4C),
      (24,0x080F41D0),(25,0x080F3C38),(26,0x080F739C),(27,0x080F261C),(28,0x080F51D8),(29,0x080F636C),
      (30,0x080F221C)]
NAME={0:'Lillia',1:'Rick',2:'Popuri',3:'Barley',4:'May',5:'Saibara',6:'Gray',7:'Duke',8:'Manna',9:'Basil',10:'Anna',11:'Mary',12:'Thomas',13:'Harris',14:'Ellen',15:'Stu',16:'Jeff',17:'Sasha',18:'Karen',19:'Doctor',20:'Elli',21:'Carter',22:'Cliff',23:'Doug',24:'Ann',25:'Kai',26:'Gotz',27:'Zack',28:'Won',29:'Gourmet',30:'Goddess'}
BACH={2,11,18,20,24}
print('idx  名字        套数  m29条目数  可攻略?')
for idx,info in NPCS:
    n=u32(info+4); arr=u32(info+8)
    total=0; m29=0; sched29=0
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0: continue
        e=ents(sp)
        c=sum(1 for _,m in e if m==29)
        m29+=c
        if e and all(m==29 for _,m in e): sched29+=1
        total+=len(e)
    print('  %-2d %-11s %2d套  %3d/%3d  %2d套全m29   %s' % (idx,NAME.get(idx,'?'),n,m29,total,sched29,'★' if idx in BACH else ''))