import struct
rom = open('D:/Gba/HMCN.gba','rb').read()
def s8(v): return v-256 if v>=128 else v
def s9(v): return v-512 if v>=256 else v
def decode(e):
    f1,f2,off,_=e; A=f1>>14; B=f2>>14
    if A==0: w=h=8<<B
    else:
        p=((B+1)>>1)+1; r2=8<<p; r0=8 if B==1 else (r2>>1)
        if A==1: h,w=r0,r2
        else: h,w=r2,r0
    return s9(f2&0x1FF), s8(f1&0xFF), w,h,off
def read_list(a):
    o=a-0x08000000; out=[]
    while len(out)<32:
        e=struct.unpack_from('<4H',rom,o+len(out)*8)
        if e[3]!=0: break
        dx,dy,w,h,off=decode(e)
        if w not in (8,16,32,64) or h not in (8,16,32,64): break
        if out and off<=out[-1][2]: break
        out.append(e)
    return out
for idx,la in ((77,0x082B59A4),(4,0x082B4A2C)):
    e=read_list(la); dec=[decode(x) for x in e]
    mx=max(o+(w//8)*(h//8) for dx,dy,w,h,o in dec)
    sm=sum((w//8)*(h//8) for dx,dy,w,h,o in dec)
    print('#%d: %d 块, max=%d, sum=%d, offsets=%s' % (idx,len(dec),mx,sm,[hex(d[4]) for d in dec]))
    print('   pieces:', [(d[0],d[1],d[2],d[3]) for d in dec])