import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def s16(a): return struct.unpack_from('<h',rom,a-0x08000000)[0]
def u8(a): return rom[a-0x08000000]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def hm(t):
    m=360+t; return '%02d:%02d'%(m//60,m%60)
MAPNAME={0:'母亲山',1:'海滨',2:'农场',3:'森林',4:'教堂后',5:'北矿石镇(过场)',6:'玫瑰广场',7:'南矿石镇',8:'母亲山顶',12:'教堂',14:'艾莲家',15:'杂货屋',16:'杂货屋楼上(杰夫家)',19:'医院',20:'医院2F',21:'达多的店/旅馆',24:'图书馆1F',25:'图书馆2F',29:'玩家家(婚后)'}
def mn(m): return MAPNAME.get(m, '?')
NPCS=[(0x08035890,0x080F2068),(0x080358F8,0x080F12DC),(0x0803595C,0x080F181C),(0x08035A98,0x080F7ED4),
      (0x08035B04,0x080F7A18),(0x08035B6C,0x080F7058),(0x08035BD4,0x080F6AF0),(0x08035C40,0x080F5BCC),
      (0x08035CA4,0x080F5F20),(0x08035D08,0x080F421C),(0x08035D74,0x080F4D9C),(0x08035DDC,0x080F45D0),
      (0x08035F18,0x080F5228),(0x08035F80,0x080F63A8),(0x08035FEC,0x080F2C14),(0x08036054,0x080F5A58),
      (0x080360BC,0x080F2C64),(0x08036124,0x080F3834),(0x0803618C,0x080F2E40),(0x080362C4,0x080F286C),
      (0x08036324,0x080F55F0),(0x08036460,0x080F6644),(0x080364C4,0x080F2354),(0x0803658C,0x080F3B4C),
      (0x080365F4,0x080F41D0),(0x08036658,0x080F3C38),(0x080367A4,0x080F6854),(0x0803680C,0x080F739C),
      (0x080368E0,0x080F261C),(0x080369DC,0x080F51D8),(0x08036A40,0),(0x08036AA0,0),(0x08036AFC,0),
      (0x08036B58,0x080F636C),(0x08036BC0,0x080F221C)]
NAME={11:'玛丽 (Mary)  [用户确认]', 16:'帕布利 (Popuri)  [用户确认]', 17:'里克 (Rick)  [推测]', 19:'多特 (Doctor)  [用户确认]', 20:'爱丽 (Elli)  [用户确认]'}
L=[]
L.append('='*78)
L.append(' HMCN (CN) 全村民日程表')
L.append(' 数据来自 ROM，非推测。NPC 编号 = 生成函数地址顺序 = 游戏内部生成顺序')
L.append('='*78)
L.append('')
L.append('时间换算: 数据里的 time 是从 06:00 起的分钟数，已全部 +6h 显示为真实时间')
L.append('')
L.append('地图编号:')
for k in sorted(MAPNAME): L.append('   m%-3d = %s' % (k, MAPNAME[k]))
L.append('   其他  = ?（待识别）')
L.append('')
L.append('路径点格式:')
L.append('   A: 第N帧到达该坐标（X轴或Y轴）')
L.append('   B: 坐标/速度/时长/朝向')
L.append('')
for idx,(spawn,info) in enumerate(NPCS):
    L.append('='*78)
    nm = NAME.get(idx, '（待确认）')
    L.append('# NPC #%d   %s' % (idx, nm))
    L.append('#   spawn = 0x%08X' % spawn)
    if info==0:
        L.append('#   无 ScheduleInfo（非日程 NPC）')
        L.append(''); continue
    f=u32(info); n=u32(info+4); arr=u32(info+8)
    L.append('#   info  = 0x%08X   select = 0x%08X   %d 套' % (info, f, n))
    L.append('='*78)
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0: continue
        cnt=u16(sp); entp=u32(sp+4)
        L.append('')
        L.append('  [日程 %d]  %d 个时段' % (si, cnt))
        for e in range(min(cnt,40)):
            ep=entp+e*8; t=u16(ep); pp=u32(ep+4)
            if not valid(pp): continue
            np_=u16(pp+4); xs=s16(pp+6); ys=s16(pp+8)
            w=u16(pp+10); loc=w&0x3FF; fac=(w>>10)&3; pt=(w>>12)&1
            L.append('    %s  m%-3d %-16s (%4d,%4d) 朝%d  %s' % (hm(t), loc, '['+mn(loc)+']', xs, ys, fac, ('%d点B'%np_) if pt else ('%d点'%np_)))
            pts=u32(pp)
            if pts and valid(pts) and 0<np_<=32:
                for k in range(np_):
                    b=pts+k*8
                    if pt:
                        c=u16(b); spd=u16(b+2); du=u16(b+4); fl=u16(b+6)
                        L.append('         B%d coord=%-5d spd=%d dur=%-3d f%d %s' % (k,c,spd,du,fl&3,'Y' if (fl>>2)&1 else 'X'))
                    else:
                        L.append('         A%d 第%-3d帧 coord=%-5d %s' % (k,u16(b),s16(b+2),'Y' if u8(b+4) else 'X'))
    L.append('')
open('D:/Gba/analysis/schedules_cn.txt','w',encoding='utf-8').write(chr(10).join(L))
print('写出 %d 行' % len(L))
print(chr(10).join(L[:45]))