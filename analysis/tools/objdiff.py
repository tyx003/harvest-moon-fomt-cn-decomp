import difflib,sys
b=open(r'D:\Gba\ref\fomt\fomt.gba','rb').read()
r=open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
S=int(sys.argv[1],16); BE=int(sys.argv[2],16); RE=int(sys.argv[3],16)
def hw(x): return [x[i:i+2] for i in range(0,len(x)-1,2)]
X=hw(b[S:BE]); Y=hw(r[S:RE])
sm=difflib.SequenceMatcher(None,Y,X,autojunk=False)
for tag,i1,i2,j1,j2 in sm.get_opcodes():
    if tag!='equal':
        print(f"{tag:8s} retail 0x{S+i1*2:06X}-0x{S+i2*2:06X} ({i2-i1:3d} hw) build 0x{S+j1*2:06X}-0x{S+j2*2:06X} ({j2-j1:3d} hw)")
