import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
# 27 个 ScheduleInfo 地址
INFO=[0x080F12DC,0x080F2068,0x080F221C,0x080F2354,0x080F261C,0x080F286C,0x080F2C14,0x080F2C64,0x080F3834,0x080F3B4C]
# 重新扫描全部
def find_infos():
    out=[]
    for a in range(0x080E7A40, 0x084E0CE0, 4):
        f=u32(a); n=u32(a+4); p=u32(a+8)
        if not (0x08000000<=f<0x08000000+0x0E7A40): continue
        if not (1<=n<=16): continue
        if not (0x080E0000<=p<0x084E0CE0): continue
        ok=0
        for i in range(n):
            q=p+i*4
            if not (0x080E0000<=q<0x084E0CE0): break
            v=u32(q)
            if v==0 or (0x080E0000<=v<0x084E0CE0): ok+=1
        if ok==n: out.append(a)
    return out
infos=find_infos()
S=set(infos)
print('ScheduleInfo: %d' % len(infos))
# 扫生成函数区 0x08035800-0x08037000，找引用 ScheduleInfo 的字面量
pairs=[]
for i in range(0x035800,0x037000,2):
    h=rom[i]|(rom[i+1]<<8)
    if (h&0xF800)!=0x4800: continue
    pc=(0x08000000+i+4)&~3
    lit=pc+((h&0xFF)*4)
    lo=lit-0x08000000
    if not (0<=lo<len(rom)-4): continue
    v=u32(lit)
    if v in S: pairs.append((0x08000000+i, v))
print('生成函数里引用 ScheduleInfo 的位置: %d' % len(pairs))
for a,v in pairs: print('   0x%08X -> ScheduleInfo 0x%08X' % (a,v))