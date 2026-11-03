import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def s16(a): return struct.unpack_from('<h',rom,a-0x08000000)[0]
def u8(a): return rom[a-0x08000000]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def find_infos():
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
def path_line(pp, indent):
    if not valid(pp): return indent+'  <bad path>'
    np_=u16(pp+4); xs=s16(pp+6); ys=s16(pp+8)
    w=u16(pp+10); loc=w&0x3FF; fac=(w>>10)&3; ptype=(w>>12)&1
    pts=u32(pp)
    s=indent+'path 0x%08X: map=%d start=(%d,%d) facing=%d points=%d type=%s' % (pp,loc,xs,ys,fac,np_,'B' if ptype else 'A')
    if pts and valid(pts) and np_<=64:
        s+='  pts@0x%08X' % pts
    return s
infos=find_infos()
print('ScheduleInfo 数量: %d' % len(infos))
lines=[]
for (a,f,n,p) in infos:
    lines.append('='*70)
    lines.append('ScheduleInfo @0x%08X   select=0x%08X   schedules=%d' % (a,f,n))
    for si in range(n):
        sp=u32(p+si*4)
        if sp==0:
            lines.append('  [%d] (null)' % si); continue
        cnt=u16(sp); entp=u32(sp+4)
        lines.append('  [%d] Schedule @0x%08X  %d 时段' % (si,sp,cnt))
        for e in range(min(cnt,32)):
            ep=entp+e*8
            t=u16(ep); pp=u32(ep+4)
            lines.append('      %02d:%02d  %s' % (t//60, t%60, path_line(pp,'').replace('path ','').strip()))
    lines.append('')
open('D:/Gba/analysis/schedules_cn.txt','w',encoding='utf-8').write(chr(10).join(lines))
print(chr(10).join(lines[:30]))