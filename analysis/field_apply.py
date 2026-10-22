import subprocess, os, sys, shutil

STAN = r'D:\Gba\ref\fomt'
CC = os.path.join(STAN, 'src', 'field.cc')
ORIG = r'D:\Gba\analysis\tmp_mig2\field.cc.orig'
PY = sys.executable
ENV = dict(os.environ)
ENV['PATH'] = r'C:\msys64\usr\bin;C:\ARMGNU\bin;' + ENV.get('PATH', '')

s = open(ORIG, encoding='utf-8', errors='surrogateescape').read()
s = s.replace("                if (date.season != 3 && GetUnk8() != 5)",
              "                if (GetUnk8() != 5)")
s = s.replace("""                    case 0x14:
                        unk_00_08 = 7;
                        unk_00_00 = 1;
                        unk_00_0C = 0;
                        break;""",
"""                    case 0x14:
                        unk_00_08 = 7;
                        break;""")
open(CC, 'w', encoding='utf-8', newline='\n').write(s)
print('applied 2 changes')

r = subprocess.run([r'C:\msys64\usr\bin\make.exe', 'build/src/field.o'], cwd=STAN, env=ENV,
                   capture_output=True, text=True)
print('build rc', r.returncode)

r = subprocess.run([PY, r'D:\Gba\analysis\migrate_obj2.py', 'src/field.o'], env=ENV,
                   capture_output=True, text=True)
print(r.stdout.strip()[-200:], r.stderr.strip()[-200:])
