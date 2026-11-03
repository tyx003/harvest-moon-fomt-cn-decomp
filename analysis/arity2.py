
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x0803F574
hs=[(k,u32(TB+k*4)) for k in range(328)]
valid=[(k,a) for k,a in hs if 0x0803EE00<=a<0x08046000]
addrs=sorted(set(a for k,a in valid))
def nxt(a):
    for b in addrs:
        if b>a: return b
    return a+0x400
arity={}
for k,a in valid:
    end=nxt(a)
    c=0
    for i in range(a-0x08000000,end-0x08000000,2):
        h=rom[i]|(rom[i+1]<<8)
        # str rX,[r6,#0] = 0x603X  或  str rX,[r6,#4].. 只取 #0
        if (h&0xFFF8)==0x6030: c+=1
    arity[k]=c
import collections
cc=collections.Counter(arity.values())
print('arity 分布:', sorted(cc.items()))
print()
for k in (0x000,0x001,0x002,0x003,0x006,0x016,0x017,0x019,0x01B,0x01F,0x020,0x021,0x022,0x03D,0x03E,0x03F,0x07C,0x104):
    print('   [0x%03X] arity=%d' % (k,arity.get(k,-1)))
