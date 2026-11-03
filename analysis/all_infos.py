import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def hm(t):
    m=360+t; return '%02d:%02d'%(m//60,m%60)
scheds={}
for a in range(0x080E7A40, 0x084E0CE0, 4):
    cnt=u16(a); p=u32(a+4)
    if not (3<=cnt<=40): continue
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
found=[]
for a in range(0x080E7A40, 0x084E0CE0, 4):
    f=u32(a); n=u32(a+4); p=u32(a+8)
    if not (0x08000000<=f<0x08000000+0x0E7A40) or not (1<=n<=64): continue
    if not (0x080E0000<=p<0x084E0CE0): continue
    ok=0
    for i in range(n):
        q=p+i*4
        if not (0x080E0000<=q<0x084E0CE0): break
        v=u32(q)
        if v==0 or v in scheds: ok+=1
    if ok==n: found.append(a)
print('ScheduleInfo 总数: %d' % len(found))
KNOWN={0x080F181C,0x080F12DC,0x080F2068,0x080F7ED4,0x080F7A18,0x080F7058,0x080F6AF0,0x080F5BCC,
       0x080F5F20,0x080F421C,0x080F4D9C,0x080F45D0,0x080F5228,0x080F63A8,0x080F2C14,0x080F5A58,
       0x080F2C64,0x080F3834,0x080F2E40,0x080F286C,0x080F55F0,0x080F6644,0x080F2354,0x080F3B4C,
       0x080F41D0,0x080F3C38,0x080F6854,0x080F739C,0x080F261C,0x080F51D8,0x080F636C,0x080F221C}
for a in found:
    if a in KNOWN: continue
    n=u32(a+4); arr=u32(a+8)
    print()
    print('★ 未映射的 ScheduleInfo 0x%08X  select=0x%08X  %d套' % (a,u32(a),n))
    for si in range(min(n,14)):
        sp=u32(arr+si*4)
        if sp==0: continue
        e=scheds[sp]
        print('   [%2d] %s' % (si,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))