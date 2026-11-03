
import struct, traceback
rom = open('D:/Gba/HMCN.gba','rb').read()
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
for a in (0x82B3AE0, 0x83ED9FC):
    try:
        p = a
        ac = u32(p); p += 4
        print('0x%X animCount=%d' % (a, ac))
        if ac > 100000: print('  太大'); continue
        p += ac*4
        fc = u32(p); p += 4
        print('  frameCount=%d' % fc)
    except Exception as e:
        traceback.print_exc()
