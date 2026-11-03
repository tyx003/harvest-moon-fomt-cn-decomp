import struct, sys
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def s16(a): return struct.unpack_from('<h',rom,a-0x08000000)[0]
def u8(a): return rom[a-0x08000000]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def find_schedule_infos():
    out=[]
    for a in range(0x080E7A40, 0x084E0CE0, 4):
        f=u32(a); n=u32(a+4); p=u32(a+8)
        if not (0x08000000<=f<0x08000000+0x0E7A40): continue
        if not (1<=n<=16): continue
        if not valid(p) or p<0x080E0000: continue
        ok=0
        for i in range(n):
            q=p+i*4
            if not valid(q): break
            v=u32(q)
            if v==0 or (0x080E0000<=v<0x084E0CE0): ok+=1
        if ok==n: out.append((a,f,n,p))
    return out
def dump_paths(info_addr, f, n, arr):
    lines=[]
    lines.append('ScheduleInfo @0x%08X  select=0x%08X  schedules=%d' % (info_addr,f,n))
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0:
            lines.append('  [%d] (null)' % si); continue
        cnt=u16(sp); entp=u32(sp+2) if False else u32(sp+4)
        lines.append('  [%d] Schedule @0x%08X  %d 个时间段' % (si,sp,cnt))
        for e in range(cnt):
            ep=entp+e*8
            t=u16(ep); pp=u32(ep+4)
            if not valid(pp): continue
            np_=u16(pp); xs=s16(pp+4); ys=s16(pp+6)
            loc=u16(pp+8) & 0x3FF
            fac=(u16(pp+8)>>10) & 3
            ptype=u8(pp+11) if False else ((u16(pp+10)>>0) & 1)
            hh=t//60; mm=t%60
            lines.append('      %02d:%02d  map=%d  start=(%d,%d) facing=%d  points=%d' % (hh,mm,loc,xs,ys,fac,np_))
    return lines
infos=find_schedule_infos()
print('找到 %d 个 ScheduleInfo' % len(infos))
out=[]
for (a,f,n,p) in infos:
    out.extend(dump_paths(a,f,n,p))
    out.append('')
open('D:/Gba/analysis/schedules_cn.txt','w',encoding='utf-8').write(chr(10).join(out))
print(chr(10).join(out[:40]))