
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
    ev=[]; i=0
    while i<len(ops):
        b=ops[i]; op=b&0x7F
        if op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]; ev.append(('call',v)); i+=5
        elif op==0x22:
            v=struct.unpack_from('<H',ops,i+1)[0]; ev.append(('push',v)); i+=3
        elif op==0x23:
            ev.append(('push',ops[i+1])); i+=2
        elif op in (0x13,0x14,0x17):
            ev.append(('pushm' if op==0x13 else ('popm' if op==0x14 else 'push'),ops[i+1])); i+=2
        elif 0x18<=op<=0x1E:
            ev.append(('br%02X'%op,None)); i+=5
        elif op==0x24:
            ev.append(('select',ops[i+1])); i+=5
        else:
            ev.append(('op%02X'%op,None)); i+=1
    return ev
a=walk(code_of(u32(TB+373*4))[4:])
b=walk(code_of(u32(TB+374*4))[4:])
def calls(ev):
    out=[]; args=[]
    for k,v in ev:
        if k=='call':
            out.append((v,tuple(args[-4:])))
            args=[]
        elif k=='push':
            args.append(v)
    return out
ca=calls(a); cb=calls(b)
print('A 调用数 %d, B 调用数 %d' % (len(ca),len(cb)))
print()
print('A 的 call 序列（前 25 个，带前 4 个 push 参数）:')
for v,args in ca[:25]: print('   call 0x%03X  %s' % (v,args))
