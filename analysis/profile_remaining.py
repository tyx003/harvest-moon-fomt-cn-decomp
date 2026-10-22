import csv
u = open(r'D:\Gba\ref\fomt\baserom.gba', 'rb').read()
c = open(r'D:\Gba\HMCN.gba', 'rb').read()
rows = {}
for r in csv.DictReader(open(r'D:\Gba\analysis\cn_obj_match.csv', encoding='utf-8')):
    rows[r['obj'].replace('\\', '/')] = r

for obj in ('asm/code_0803EE94.o', 'asm/code_809E804.o', 'asm/game_state.o',
            'asm/code_0803A8A4.o', 'asm/new_game.o', 'asm/intro_scene.o',
            'src/field.o', 'src/barn.o', 'src/new.o'):
    r = rows[obj]
    us = int(r['us_start'], 16); cn = int(r['cn_start'], 16); n = int(r['us_size'])
    h = min(0x2000, n)
    head = sum(1 for i in range(h) if c[cn + i] == u[us + i]) / h
    allm = sum(1 for i in range(n) if c[cn + i] == u[us + i]) / n
    print('%-28s size=%-7d 前8KB=%.2f 整体=%.2f' % (obj, n, head, allm))
