
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def parse(addr):
    o=addr-0x08000000
    if rom[o:o+4]!=b'RIFF': return 'not RIFF: '+rom[o:o+8].hex()
    size=u32(addr+4); p=o+8
    r=[]
    if rom[p:p+4]!=b'SCR ': return 'no SCR'
    p+=4
    while p<o+8+size:
        tag=rom[p:p+4]
        ln=u32(0x08000000+p+4)
        data=rom[p+8:p+8+ln]
        r.append('%s(%d) %s' % (tag.decode('latin1').strip(),ln,data.hex()))
        p+=8+ln
        if ln%2: p+=1
    return ' | '.join(r)
for a in (0x0850A668,0x08598EC4,0x085997DC,0x08517A8C):
    print('0x%08X:' % a)
    print('   ', parse(a)[:300])
    print()
