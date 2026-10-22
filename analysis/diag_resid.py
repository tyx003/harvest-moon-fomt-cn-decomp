import csv, subprocess, os
ANA = r'D:\Gba\analysis'
CN = r'D:\Gba\HMCN.gba'
rows = {}
for r in csv.DictReader(open(os.path.join(ANA, 'cn_obj_match.csv'), encoding='utf-8')):
    rows[r['obj'].replace('\\', '/')] = r
cn = open(CN, 'rb').read()
for o in ('asm/sram_proxy_2.o', 'asm/interrupt.o', 'asm/game_scene.o',
          'asm/code_entities_08034CEC.o', 'asm/hardware.o', 'asm/main.o'):
    r = rows[o]
    size = int(r['us_size']); start = int(r['cn_start'], 16)
    obj = os.path.join(r'D:\Gba\recon\fomt_cn\cn_obj',
                       os.path.splitext(os.path.basename(o))[0] + '_cn.o')
    b = os.path.join(ANA, 'tmp_mig2', 'x.bin')
    subprocess.run(['arm-none-eabi-objcopy', '-O', 'binary', '--only-section=.text', obj, b], check=True)
    t = open(b, 'rb').read()
    rom = cn[start - 0x08000000:start - 0x08000000 + size]
    d = [i for i in range(min(len(t), len(rom))) if t[i] != rom[i]]
    print('%-30s size=%-5d len=%-5d diff=%-4d %s' % (o, size, len(t), len(d), [hex(x) for x in d[:8]]))
