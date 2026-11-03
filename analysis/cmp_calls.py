
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
def code_of(addr):
    o=addr-0x08000000
    size=u32(addr+4); p=o+8+4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE': return rom[p+8:p+8+ln]
        p+=8+ln
        if ln%2: p+=1
    return None
def walk(ops):
    es=[]; i=0; args=[]
    while i<len(ops):
        op=ops[i]&0x7F
        if op==0x21:
            v=u32(0x08000000+0); v=struct.unpack_from('<I',ops,i+1)[0]
            es.append((v,tuple(args))); args=[]; i+=5
        elif op==0x22:
            args.append(struct.unpack_from('<H',ops,i+1)[0]); i+=3
        elif op==0x23:
            args.append(ops[i+1]); i+=2
        elif op in (0x13,0x14,0x17):
            args.append(('m',ops[i+1])); i+=2
        elif 0x18<=op<=0x1E: i+=5
        elif op==0x24: i+=5
        else: i+=1
    return es
A=walk(code_of(u32(TB+373*4))[4:])
B=walk(code_of(u32(TB+374*4))[4:])
print('A 事件数 %d   B 事件数 %d' % (len(A),len(B)))
# 对齐比较
n=min(len(A),len(B))
first=None
for k in range(n):
    if A[k]!=B[k]:
        first=k; break
print('第一个差异在索引 %s' % first)
if first is not None:
    for k in range(max(0,first-6), min(n,first+8)):
        ma='  <<<' if A[k]!=B[k] else ''
        print('  [%3d] A: call 0x%03X %-22s  B: call 0x%03X %-22s%s' % (k,A[k][0],A[k][1],B[k][0],B[k][1],ma))
