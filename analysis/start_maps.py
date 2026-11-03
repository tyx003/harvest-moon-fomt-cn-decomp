import struct, collections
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
NPCS=[(0x08035890,0x080F2068),(0x080358F8,0x080F12DC),(0x0803595C,0x080F181C),(0x08035A98,0x080F7ED4),
      (0x08035B04,0x080F7A18),(0x08035B6C,0x080F7058),(0x08035BD4,0x080F6AF0),(0x08035C40,0x080F5BCC),
      (0x08035CA4,0x080F5F20),(0x08035D08,0x080F421C),(0x08035D74,0x080F4D9C),(0x08035DDC,0x080F45D0),
      (0x08035F18,0x080F5228),(0x08035F80,0x080F63A8),(0x08035FEC,0x080F2C14),(0x08036054,0x080F5A58),
      (0x080360BC,0x080F2C64),(0x08036124,0x080F3834),(0x0803618C,0x080F2E40),(0x080362C4,0x080F286C),
      (0x08036324,0x080F55F0),(0x08036460,0x080F6644),(0x080364C4,0x080F2354),(0x0803658C,0x080F3B4C),
      (0x080365F4,0x080F41D0),(0x08036658,0x080F3C38),(0x080367A4,0x080F6854),(0x0803680C,0x080F739C),
      (0x080368E0,0x080F261C),(0x080369DC,0x080F51D8),(0x08036A40,0),(0x08036AA0,0),(0x08036AFC,0),
      (0x08036B58,0x080F636C),(0x08036BC0,0x080F221C)]
print('每个 NPC 的「06:00 所在地」（= 出发点/家）:')
starts=collections.Counter()
for idx,(sp,info) in enumerate(NPCS):
    if info==0: continue
    n=u32(info+4); arr=u32(info+8)
    firsts=collections.Counter()
    for si in range(n):
        s2=u32(arr+si*4)
        if s2==0: continue
        e=ents(s2)
        if e: firsts[e[0][1]]+=1
    if not firsts: continue
    m,c=firsts.most_common(1)[0]
    starts[m]+=1
    print('  #%2d  06:00 在 m%-3d （%d/%d 套）' % (idx,m,c,n-1))
print()
print('按出发点分组:')
for m,c in starts.most_common(): print('  m%-3d  %d 个 NPC' % (m,c))