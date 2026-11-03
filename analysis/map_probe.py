
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def lz77(off):
    if rom[off]!=0x10: return None,'hdr=%02X'%rom[off]
    size=rom[off+1]|(rom[off+2]<<8)|(rom[off+3]<<16)
    out=bytearray(); p=off+4
    while len(out)<size:
        flags=rom[p]; p+=1
        for b in range(8):
            if len(out)>=size: break
            if flags & (0x80>>b):
                b1=rom[p]; b2=rom[p+1]; p+=2
                ln=(b1>>4)+3; disp=((b1&0xF)<<8)|b2
                for k in range(ln): out.append(out[-disp])
            else:
                out.append(rom[p]); p+=1
    return bytes(out[:size]),'size=%d'%size
T=0x08105A24
for i in (0,2,5,15,29):
    o=T+i*0x28
    print('=== 地图 %d (w=%d h=%d) ===' % (i,u16(o+0x20),u16(o+0x22)))
    for k in range(8):
        p=u32(o+k*4)
        tag=''
        if 0x08000000<=p<0x08000000+len(rom):
            d,msg=lz77(p-0x08000000)
            tag='LZ77 %s'%msg if d is not None else msg
        print('  +0x%02X = 0x%08X  %s' % (k*4,p,tag))
    print()
