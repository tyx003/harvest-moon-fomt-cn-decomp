"""批量：对给定 object 列表做「只迁 .text」并验证；失败自动回滚 placement。

用法：python batch_textonly.py obj1 obj2 ...
"""
import os, sys, csv, subprocess, shutil

ANA = r'D:\Gba\analysis'
PL  = os.path.join(ANA, 'placements.txt')
PY  = sys.executable
MAKE = r'C:\msys64\usr\bin\make.exe'
ENV = dict(os.environ)
ENV['PATH'] = r'C:\msys64\usr\bin;C:\msys64\ucrt64\bin;C:\ARMGNU\bin;' + ENV.get('PATH', '')

rows = {r['obj'].replace('\\', '/'): r for r in
        csv.DictReader(open(os.path.join(ANA, 'cn_obj_match.csv'), encoding='utf-8'))}

def run(cmd, cwd=None):
    return subprocess.run(cmd, cwd=cwd, env=ENV, capture_output=True, text=True)

def placements():
    return [l for l in open(PL, encoding='utf-8').read().splitlines() if l.strip() and not l.startswith('#')]

def save_placements(lines):
    lines = sorted(lines, key=lambda l: int(l.split()[0], 16))
    open(PL, 'w', encoding='utf-8', newline='\n').write('\n'.join(lines) + '\n')

results = []
for obj in sys.argv[1:]:
    r = rows.get(obj)
    if not r:
        results.append((obj, 'NO_ROW')); continue
    size = int(r['us_size'])
    cn_start = int(r['cn_start'], 16) if r['cn_start'] else 0
    if not cn_start:
        results.append((obj, 'NO_CN')); continue
    name = os.path.splitext(os.path.basename(obj))[0]
    # 1) 生成 .s
    p = run([PY, os.path.join(ANA, 'migrate_obj.py'), obj])
    if 'OK' not in p.stdout:
        results.append((obj, 'MIGRATE_FAIL: ' + p.stdout.strip())); continue
    entry = '0x%08X 0x%X cn:%s_cn.o' % (cn_start, size, name)
    old = placements()
    save_placements([l for l in old if not l.endswith(name + '_cn.o')] + [entry])
    # 2) 生成 + 构建
    p = run([PY, os.path.join(ANA, 'gen_assets.py')])
    if p.returncode:
        results.append((obj, 'GEN_FAIL')); save_placements(old); continue
    run([MAKE, 'clean'], cwd=r'D:\Gba\recon\fomt_cn')
    p = run([MAKE, '-j8'], cwd=r'D:\Gba\recon\fomt_cn')
    if p.returncode:
        tail = (p.stdout + p.stderr).strip().splitlines()[-2:]
        results.append((obj, 'BUILD_FAIL: ' + ' | '.join(tail)))
        save_placements(old); continue
    p = run([MAKE, 'compare'], cwd=r'D:\Gba\recon\fomt_cn')
    if 'OK' in p.stdout:
        results.append((obj, 'OK'))
    else:
        out = p.stdout + p.stderr
        results.append((obj, 'COMPARE_FAIL: ' + ' '.join(out.strip().splitlines()[-2:])))
        save_placements(old)
        run([PY, os.path.join(ANA, 'gen_assets.py')])

for obj, st in results:
    print('%-30s %s' % (obj, st))
