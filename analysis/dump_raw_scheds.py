import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def hm(t):
    m=360+t; return '%02d:%02d'%(m//60,m%60)
MAP={5:'过场',12:'教堂',15:'?',16:'帕布利家',19:'广场',21:'海滨'}
def mn(m): return MAP.get(m,'')
scheds={}
for a in range(0x080E7A40, 0x084E0CE0, 4):
    cnt=u16(a); p=u32(a+4)
    if not (3<=cnt<=12): continue
    if not valid(p) or p<0x080E0000: continue
    ok=0; ents=[]
    for e in range(cnt):
        ep=p+e*8
        if not valid(ep+8): break
        t=u16(ep); pp=u32(ep+4)
        if not valid(pp): break
        m=u16(pp+10)&0x3FF
        if m>600: break
        ents.append((t,m)); ok+=1
    if ok==cnt: scheds[a]=ents
# 谁引用这些 Schedule
owner={}
for a in range(0x080E7A40, 0x084E0CE0, 4):
    f=u32(a); n=u32(a+4); arr=u32(a+8)
    if not (0x08000000<=f<0x08000000+0x0E7A40) or not (1<=n<=16): continue
    if not (0x080E0000<=arr<0x084E0CE0): continue
    ok=True
    for i in range(n):
        q=arr+i*4
        if not valid(q): ok=False; break
        v=u32(q)
        if v and v not in scheds: ok=False; break
        if v: owner.setdefault(v,[]).append((a,i))
L=[]
L.append('所有日程结构（按地址排序，共 %d 个）' % len(scheds))
L.append('格式: 地址 | 归属 | 时间:地图序列')
L.append('')
for a in sorted(scheds):
    ents=scheds[a]
    own=owner.get(a,[])
    tag=','.join('0x%08X[%d]'%(o,i) for o,i in own) if own else '(未引用)'
    L.append('0x%08X  %-26s  %s' % (a, tag, '  '.join('%s:m%d%s'%(hm(t),m,('('+mn(m)+')') if mn(m) else '') for t,m in ents)))
open('D:/Gba/analysis/all_schedules_raw.txt','w',encoding='utf-8').write(chr(10).join(L))
print('写出 %d 个日程' % len(scheds))
print(chr(10).join(L[:30]))