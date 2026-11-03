import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def find_infos():
    out=[]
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
        if ok==n: out.append(a)
    return out
def hm(t):
    m=360+t; return '%02d:%02d'%(m//60,m%60)
def sched_entries(sp):
    cnt=u16(sp); entp=u32(sp+4); out=[]
    for e in range(min(cnt,40)):
        ep=entp+e*8; t=u16(ep); pp=u32(ep+4)
        if not valid(pp): continue
        out.append((t, u16(pp+10)&0x3FF))
    return out
print('搜索：既有「全天单图」又有「09/12/14/18 四点外访」的 ScheduleInfo')
for a in find_infos():
    n=u32(a+4); arr=u32(a+8)
    sigs=[]
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0: continue
        ents=sched_entries(sp)
        sigs.append((si,ents))
    has_single=any(len(e)==1 for _,e in sigs)
    wed=None
    for si,e in sigs:
        ts=[t for t,_ in e]
        # 09:00(180) 12:00(360) 14:00(480) 18:00(720) 附近
        def near(x,tol=20): return any(abs(t-x)<=tol for t in ts)
        if len(e)>=5 and near(180) and near(360) and near(480) and near(720):
            wed=(si,e); break
    if has_single and wed:
        print()
        print('  ★ ScheduleInfo 0x%08X  (%d 套)' % (a,n))
        for si,e in sigs:
            print('    [%d] %s' % (si, ' '.join('%s:m%d'%(hm(t),m) for t,m in e)))