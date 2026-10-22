import subprocess, os, sys, re, shutil

CC = r'D:\Gba\ref\fomt\src\barn.cc'
ORIG = r'D:\Gba\analysis\tmp_mig2\barn.cc.orig'
PY = sys.executable
STAN = r'D:\Gba\ref\fomt'
ENV = dict(os.environ)
ENV['PATH'] = r'C:\msys64\usr\bin;C:\ARMGNU\bin;' + ENV.get('PATH', '')

COW_OLD = """        u32 max_new_affection = parent_cow->GetAffection() / 2;
        if (max_new_affection > 1)
            new_cow.AddAffection(rand() % max_new_affection);"""
SHEEP_OLD = """        u32 max_new_affection = parent_sheep->GetAffection() / 2;
        if (max_new_affection > 1)
            new_sheep.AddAffection(rand() % max_new_affection);"""

VARIANTS = {
    'A_inline': ("        new_cow.AddAffection(rand() % (parent_cow->GetAffection() / 2));",
                 "        new_sheep.AddAffection(rand() % (parent_sheep->GetAffection() / 2));"),
    'B_cast':   ("        new_cow.AddAffection(rand() % (u32)(parent_cow->GetAffection() / 2));",
                 "        new_sheep.AddAffection(rand() % (u32)(parent_sheep->GetAffection() / 2));"),
    'C_int':    ("        int max_new_affection = parent_cow->GetAffection() / 2;\n        new_cow.AddAffection(rand() % max_new_affection);",
                 "        int max_new_affection = parent_sheep->GetAffection() / 2;\n        new_sheep.AddAffection(rand() % max_new_affection);"),
    'E_hoist':  ("        u32 r = rand();
        u32 max_new_affection = parent_cow->GetAffection() / 2;
        if (max_new_affection > 1)
            new_cow.AddAffection(r % max_new_affection);",
                 "        u32 r = rand();
        u32 max_new_affection = parent_sheep->GetAffection() / 2;
        if (max_new_affection > 1)
            new_sheep.AddAffection(r % max_new_affection);"),
    'F_hoist_int': ("        int r = rand();
        int max_new_affection = parent_cow->GetAffection() / 2;
        if (max_new_affection > 1)
            new_cow.AddAffection(r % max_new_affection);",
                 "        int r = rand();
        int max_new_affection = parent_sheep->GetAffection() / 2;
        if (max_new_affection > 1)
            new_sheep.AddAffection(r % max_new_affection);"),
    'D_u32_noguard': ("        u32 max_new_affection = parent_cow->GetAffection() / 2;\n        new_cow.AddAffection(rand() % max_new_affection);",
                      "        u32 max_new_affection = parent_sheep->GetAffection() / 2;\n        new_sheep.AddAffection(rand() % max_new_affection);"),
}

def build():
    r = subprocess.run([r'C:\msys64\usr\bin\make.exe', 'build/src/barn.o'], cwd=STAN, env=ENV,
                       capture_output=True, text=True)
    return r.returncode == 0, (r.stdout + r.stderr)[-200:]

for name, (cow, sheep) in VARIANTS.items():
    s = open(ORIG, encoding='utf-8', errors='surrogateescape').read()
    assert COW_OLD in s and SHEEP_OLD in s
    s = s.replace(COW_OLD, cow).replace(SHEEP_OLD, sheep)
    open(CC, 'w', encoding='utf-8', newline='\n').write(s)
    ok, err = build()
    if not ok:
        print('%-14s BUILD_FAIL %s' % (name, err[:80])); continue
    r = subprocess.run([PY, r'D:\Gba\analysis\migrate_obj2.py', 'src/barn.o'], env=ENV,
                       capture_output=True, text=True)
    out = r.stdout.strip().splitlines()[-1] if r.stdout.strip() else r.stderr[-100:]
    print('%-14s %s' % (name, out))

shutil.copyfile(ORIG, CC)
build()
print('restored')
