import struct
d = open('D:/Gba/HMCN.gba','rb').read()
LO, HI = 0x080F0000, 0x084E0CE0
runs = []
i = 0
n = len(d)//4
while i < n:
    v = struct.unpack_from('<I', d, i*4)[0]
    if LO <= v < HI:
        j = i
        while j < n:
            w = struct.unpack_from('<I', d, j*4)[0]
            if not (LO <= w < HI): break
            j += 1
        if j - i >= 8: runs.append((i*4, j-i))
        i = j
    else:
        i += 1
print('指向 gfx 区的指针表:', len(runs))
for off, cnt in runs[:12]:
    vals = [struct.unpack_from('<I', d, off+k*4)[0] for k in range(min(cnt,4))]
    print('  0x%08X  %d 项, 前几个: %s' % (0x08000000+off, cnt, ' '.join('%08X'%v for v in vals)))