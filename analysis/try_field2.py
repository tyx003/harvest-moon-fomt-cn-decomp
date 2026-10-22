import subprocess, os, shutil, sys

CC = r'D:\Gba\ref\fomt\src\field.cc'
ORIG = r'D:\Gba\analysis\tmp_mig2\field.cc.orig'
PY = sys.executable
STAN = r'D:\Gba\ref\fomt'
ENV = dict(os.environ)
ENV['PATH'] = r'C:\msys64\usr\bin;C:\ARMGNU\bin;' + ENV.get('PATH', '')

SEASON_OLD = """                    case 0x14:
                        unk_00_08 = 7;
                        unk_00_00 = 1;
                        unk_00_0C = 0;
                        break;"""

DAY_OLD = "                if (date.season != 3 && GetUnk8() != 5)"
DAY_NEW = "                if (GetUnk8() != 5)"

def apply(season_body, day=True):
    s = open(ORIG, encoding='utf-8', errors='surrogateescape').read()
    if day:
        s = s.replace(DAY_OLD, DAY_NEW)
    if season_body is not None:
        s = s.replace(SEASON_OLD, season_body)
    open(CC, 'w', encoding='utf-8', newline='\n').write(s)

VARIANTS = {
    'A_7_only': """                    case 0x14:
                        unk_00_08 = 7;
                        break;""",
    'B_7_00zero': """                    case 0x14:
                        unk_00_08 = 7;
                        unk_00_00 = 0;
                        break;""",
    'C_7_00zero_0C': """                    case 0x14:
                        unk_00_08 = 7;
                        unk_00_00 = 0;
                        unk_00_0C = 0;
                        break;""",
    'D_7_0C': """                    case 0x14:
                        unk_00_08 = 7;
                        unk_00_0C = 0;
                        break;""",
}

def build():
    r = subprocess.run([r'C:\msys64\usr\bin\make.exe', 'build/src/field.o'], cwd=STAN, env=ENV,
                       capture_output=True, text=True)
    return r.returncode == 0, (r.stdout + r.stderr)[-200:]

for name, body in VARIANTS.items():
    apply(body)
    ok, err = build()
    if not ok:
        print('%-16s BUILD_FAIL %s' % (name, err[-80:])); continue
    r = subprocess.run([PY, r'D:\Gba\analysis\migrate_obj2.py', 'src/field.o'], env=ENV,
                       capture_output=True, text=True)
    out = r.stdout + r.stderr
    line = [l for l in out.splitlines() if 'field.o' in l or '尺寸' in l]
    print('%-16s %s' % (name, ' | '.join(line[-2:])))

shutil.copyfile(ORIG, CC)
build()
print('restored')
