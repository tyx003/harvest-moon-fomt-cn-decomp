import struct, collections
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def hm(t):
    m=360+t; return '%02d:%02d'%(m//60,m%60)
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
print('09:00-17:00 期间「单一地图占比 >= 80%」的日程:')
res=[]
for a,e in scheds.items():
    cnt=collections.Counter()
    for k in range(len(e)):
        t,m=e[k]
        nxt=e[k+1][0] if k+1<len(e) else t+120
        for mm in range(max(t,180), min(nxt,660), 10):
            cnt[m]+=10
    if not cnt: continue
    m,sec=cnt.most_common(1)[0]
    tot=sum(cnt.values())
    if sec/tot>=0.75 and sec>=300:
        res.append((sec/tot, a, m, e))
for r,a,m,e in sorted(res, reverse=True)[:20]:
    print('  %.2f  0x%08X  主图m%d  %s' % (r,a,m,'  '.join('%s:m%d'%(hm(t),mm) for t,mm in e)))