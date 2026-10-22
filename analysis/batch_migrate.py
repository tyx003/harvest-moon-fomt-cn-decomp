"""逐个尝试把 Stan object（.text + 可选 .rodata）嵌进 CN 构建，
只要 make compare 仍 OK 就保留。"""
import os, subprocess

CD   = r'D:\Gba\recon\fomt_cn'
ANA  = r'D:\Gba\analysis'
PYE  = r'C:\msys64\ucrt64\bin\python.exe'
GEN  = os.path.join(ANA, 'gen_assets.py')
PL   = os.path.join(ANA, 'placements.txt')
LOG  = os.path.join(ANA, 'migration_log.txt')
UNITS = os.path.join(ANA, 'units.txt')
OVR  = os.path.join(ANA, 'symbol_overrides.txt')
FIX  = os.path.join(ANA, 'fix_calls.py')
BASH = r'C:\msys64\usr\bin\bash.exe'
ENV  = dict(os.environ)

def load_placements():
    out = []
    if os.path.exists(PL):
        for l in open(PL, encoding='utf-8'):
            l = l.strip()
            if not l or l.startswith('#'):
                continue
            f = l.split()
            out.append((int(f[0], 16), int(f[1], 16), f[2], f[3] if len(f) > 3 else '.text'))
    return out

def save(ps):
    with open(PL, 'w', encoding='utf-8', newline='\n') as fp:
        fp.write('# CN 地址      大小     Stan 目标文件              [section]\n')
        for a, s, o, sec in sorted(ps):
            fp.write('0x%08X 0x%X %s%s\n' % (a, s, o, '' if sec == '.text' else ' ' + sec))

def overlap(a, s, ps):
    return any(a < b + t and b < a + s for b, t, _, _ in ps)

def build_ok():
    cmd = ('export PATH=/c/msys64/usr/bin:/c/ARMGNU/bin:$PATH; '
           'cd /d/Gba/recon/fomt_cn && make clean >/dev/null 2>&1; '
           'make compare 2>&1 | tail -3')
    r = subprocess.run([BASH, '-c', cmd], capture_output=True, text=True)
    return 'hmcn.gba: OK' in (r.stdout or ''), (r.stdout or r.stderr or '')[-300:]

units = []
for l in open(UNITS, encoding='utf-8'):
    l = l.strip()
    if not l or l.startswith('#'):
        continue
    f = l.split()
    m, obj, ta, ts = float(f[0]), f[1], int(f[2], 16), int(f[3], 16)
    rd = (int(f[4], 16), int(f[5], 16)) if len(f) > 5 else None
    units.append((m, obj, ta, ts, rd))
units.sort(reverse=True)

accepted = load_placements()
log = []
print('start with', len(accepted), 'placements', flush=True)
try:
    for m, obj, ta, ts, rd in units:
        if any(x[2] == obj for x in accepted):
            continue
        if overlap(ta, ts, accepted):
            log.append('SKIP overlap  %-32s 0x%08X' % (obj, ta)); print(log[-1], flush=True); continue
        new = accepted + [(ta, ts, obj, '.text')]
        if rd and not overlap(rd[0], rd[1], accepted):
            new.append((rd[0], rd[1], obj, '.rodata'))
        save(new)
        subprocess.run([PYE, GEN], capture_output=True)
        ok, msg = build_ok()
        if not ok and obj.endswith('.o') and not obj.startswith('..'):
            # 用 CN ROM 里 bl 的真实目标修正符号表，再试一次
            ovr_bak = open(OVR, encoding='utf-8').read() if os.path.exists(OVR) else None
            subprocess.run([PYE, FIX, obj, '0x%08X' % ta], capture_output=True)
            subprocess.run([PYE, GEN], capture_output=True)
            ok2, msg2 = build_ok()
            if ok2:
                ok, msg = True, msg2
            else:
                # 回滚符号修正，避免污染
                if ovr_bak is None:
                    if os.path.exists(OVR):
                        os.remove(OVR)
                else:
                    open(OVR, 'w', encoding='utf-8', newline='\n').write(ovr_bak)
                msg = msg2
        if ok:
            accepted = new
            log.append('OK   %.3f %-32s 0x%08X%s' % (m, obj, ta, ' +rodata' if rd else ''))
        else:
            log.append('FAIL %.3f %-32s 0x%08X  %s' % (m, obj, ta, msg.replace('\n', ' ')[:110]))
        print(log[-1], flush=True)
finally:
    save(accepted)
    subprocess.run([PYE, GEN], capture_output=True)
    open(LOG, 'w', encoding='utf-8', newline='\n').write('\n'.join(log) + '\n')
    print('accepted', len(accepted))
