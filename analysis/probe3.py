
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress as D
rom=open('D:/Gba/HMCN.gba','rb').read()
for off in (0x42188C, 0x400244, 0x408088):
    try:
        out=D.unpack(rom, off)
        print('0x%08X -> %d 字节, 格式 %s' % (0x08000000+off, len(out[0]), out[2]))
    except Exception as e:
        print('0x%08X 失败: %s' % (0x08000000+off, e))
# 全 ROM 快速扫描（只测 0x70 标记，验证大小字段）
n=0; ok=0
for i in range(0, len(rom)-4, 2):
    if rom[i]==0x70:
        sz=rom[i+1]|(rom[i+2]<<8)|(rom[i+3]<<16)
        if 512<=sz<=65536:
            n+=1
            if n<=5:
                try:
                    out=D.unpack(rom,i); ok+=1
                    print('  验证通过 0x%08X -> %d' % (0x08000000+i, len(out[0])))
                except Exception: pass
print('0x70 候选 %d 个（校验大小字段）' % n)
