
import struct, collections
rom=open('D:/Gba/Harvest Moon - Friends of Mineral Town (USA).gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def code_of(addr):
    o=addr-0x08000000
    size=u32(addr+4); p=o+8+4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE': return rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return None
def scan(addr,label):
    c=code_of(addr); ops=c[4:]
    args=collections.Counter()
    i=0
    while i<len(ops)-4:
        if ops[i]==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]
            args[v]+=1
            i+=5
        else:
            i+=1
    print('%s  0x%08X  ops=%d' % (label,addr,len(ops)))
    print('   21 的参数(出现次数):', sorted(args.items(), key=lambda kv:-kv[1])[:18])
    return args
a=scan(0x082E616C,'A -> map25')
print()
b=scan(0x082E6F5C,'B -> map22')
print()
print('只在 A 里的:', sorted(set(a)-set(b))[:20])
print('只在 B 里的:', sorted(set(b)-set(a))[:20])
