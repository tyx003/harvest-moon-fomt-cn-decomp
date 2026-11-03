import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def hm(t):
    m=360+t; return '%02d:%02d'%(m//60,m%60)
# 所有 Schedule 结构
scheds={}
for a in range(0x080E7A40, 0x084E0CE0, 4):
    cnt=u16(a); p=u32(a+4)
    if not (3<=cnt<=12): continue
    if not (0x080E0000<=p<0x084E0CE0): continue
    ok=0; ents=[]
    for e in range(cnt):
        ep=p+e*8
        t=u16(ep); pp=u32(ep+4)
        if not (0x08000000<=pp<0x08000000+len(rom)): break
        m=u16(pp+10)&0x3FF
        if m>600: break
        ents.append((t,m)); ok+=1
    if ok==cnt and ents==sorted(ents): scheds[a]=ents
# 被 27 个 ScheduleInfo 引用的
ref=set()
for a in range(0x080E7A40, 0x084E0CE0, 4):
    f=u32(a); n=u32(a+4); p=u32(a+8)
    if not (0x08000000<=f<0x08000000+0x0E7A40) or not (1<=n<=16): continue
    if not (0x080E0000<=p<0x084E0CE0): continue
    ok=0
    for i in range(n):
        q=p+i*4
        if not (0x080E0000<=q<0x084E0CE0): break
        v=u32(q)
        if v==0 or (0x080E0000<=v<0x084E0CE0): ok+=1
    if ok==n:
        for i in range(n):
            v=u32(p+i*4)
            if v: ref.add(v)
un=[a for a in scheds if a not in ref]
print('未被任何 ScheduleInfo 引用的日程: %d 个' % len(un))
for a in sorted(un):
    e=scheds[a]
    print('  0x%08X  %s' % (a,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))