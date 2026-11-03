import struct, collections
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
buckets=collections.defaultdict(collections.Counter)
for a in find_infos():
    n=u32(a+4); arr=u32(a+8)
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0: continue
        cnt=u16(sp); entp=u32(sp+4)
        ents=[]
        for e in range(min(cnt,40)):
            ep=entp+e*8; t=u16(ep); pp=u32(ep+4)
            if not valid(pp): continue
            ents.append((t,u16(pp+10)&0x3FF))
        for k in range(len(ents)):
            t,m=ents[k]
            nxt=ents[k+1][0] if k+1<len(ents) else t+60
            for minute in range(t, min(nxt,t+240), 30):
                h=(360+minute)//60
                buckets[h][m]+=1
print('各时段 NPC 停留地图分布（前 4）:')
for h in range(6,24):
    c=buckets[h]
    if not c: continue
    top=c.most_common(4)
    print('  %02d:00  %s' % (h, ' '.join('m%d(%d)'%(m,k) for m,k in top)))