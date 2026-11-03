b=open(r'D:\Gba\ref\fomt\fomt.gba','rb').read()
r=open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
best=None
for o in range(0x8000,0x1A900,4):
    if r[o:o+1024]==b[o+124:o+124+1024]:
        best=o; break
print('first +124 match starts',hex(best) if best else None)
# also find the last place where r[o:o+256]==b[o:o+256]
last=None
for o in range(0,0x1A900,4):
    if r[o:o+256]==b[o:o+256]: last=o
print('last unshifted 256-match start',hex(last) if last else None)
