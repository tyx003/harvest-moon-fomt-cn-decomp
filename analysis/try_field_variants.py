import subprocess, os, shutil, sys

CC = r'D:\Gba\ref\fomt\src\field.cc'
BASE = r'D:\Gba\analysis\tmp_mig2\field.cc.step1'   # 已含 date.season!=3 的删除
PY = sys.executable
STAN = r'D:\Gba\ref\fomt'
ENV = dict(os.environ)
ENV['PATH'] = r'C:\msys64\usr\bin;C:\ARMGNU\bin;' + ENV.get('PATH', '')

BODY_OLD = """                    case 0x14:
                        unk_00_08 = 7;
                        unk_00_00 = 1;
                        unk_00_0C = 0;
                        break;"""

VARIANTS = {
    'A_keep_all': BODY_OLD,
    'B_drop_0C': """                    case 0x14:
                        unk_00_08 = 7;
                        unk_00_00 = 1;
                        break;""",
    'C_only_08': """                    case 0x14:
                        unk_00_08 = 7;
                        break;""",
    'D_drop_00_0C': """                    case 0x14:
                        unk_00_08 = 7;
                        break;""",
}

def build():
    r = subprocess.run([r'C:\msys64\usr\bin\make.exe', 'build/src/field.o'], cwd=STAN, env=ENV,
                       capture_output=True, text=True)
    return r.returncode == 0, (r.stdout + r.stderr)[-300:]

for name, body in VARIANTS.items():
    s = open(BASE, encoding='utf-8', errors='surrogateescape').read()
    if BODY_OLD not in s:
        print('pattern missing'); break
    s = s.replace(BODY_OLD, body)
    open(CC, 'w', encoding='utf-8', newline='\n').write(s)
    ok, err = build()
    if not ok:
        print('%-14s BUILD_FAIL %s' % (name, err[-100:])); continue
    r = subprocess.run([PY, r'D:\Gba\analysis\migrate_obj2.py', 'src/field.o'], env=ENV,
                       capture_output=True, text=True)
    line = [l for l in r.stdout.splitlines() if 'field.o' in l]
    print('%-14s %s' % (name, line[-1] if line else r.stderr[-100:]))

shutil.copyfile(BASE, CC)
build()
print('restored to step1')
