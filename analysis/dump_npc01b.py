import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def s16(a): return struct.unpack_from('<h',rom,a-0x08000000)[0]
def u8(a): return rom[a-0x08000000]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def dump_info(addr, title, L):
    f=u32(addr); n=u32(addr+4); arr=u32(addr+8)
    L.append('='*74)
    L.append('%s' % title)
    L.append('  ScheduleInfo @0x%08X   select=0x%08X   schedules=%d' % (addr,f,n))
    L.append('='*74)
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0:
            L.append('  [%d] (null)' % si); continue
        cnt=u16(sp); entp=u32(sp+4)
        L.append('')
        L.append('  [日程 %d]  %d 个时段' % (si,cnt))
        for e in range(min(cnt,40)):
            ep=entp+e*8
            t=u16(ep); pp=u32(ep+4)
            if not valid(pp): continue
            np_=u16(pp+4); xs=s16(pp+6); ys=s16(pp+8)
            w=u16(pp+10); loc=w&0x3FF; fac=(w>>10)&3; ptype=(w>>12)&1
            L.append('    %02d:%02d  地图%-3d  起点(%4d,%4d)  朝向%d  路径点%2d  %s' % (t//60,t%60,loc,xs,ys,fac,np_,'B' if ptype else 'A'))
            pts=u32(pp)
            if pts and valid(pts) and np_<=32:
                for k in range(np_):
                    b=pts+k*8
                    if ptype:
                        c=u16(b); spd=u16(b+2); du=u16(b+4); fl=u16(b+6)
                        L.append('           B[%d] 坐标=%-5d 速度=%-2d 时长=%-3d 朝向=%d %s' % (k,c,spd,du,fl&3,'Y轴' if (fl>>2)&1 else 'X轴'))
                    else:
                        inst=u16(b); c=s16(b+2); fl=u8(b+4)
                        L.append('           A[%d] 第%-3d帧 坐标=%-5d %s' % (k,inst,c,'Y轴' if fl else 'X轴'))
    L.append('')
L=[]
dump_info(0x080F2068,'NPC 0  （用户猜测：里克）',L)
dump_info(0x080F12DC,'NPC 1  （用户猜测：帕布利）',L)
open('D:/Gba/analysis/npc01_schedules.txt','w',encoding='utf-8').write(chr(10).join(L))
print(chr(10).join(L))