"""Experiment harness for the func_080204CC draft: mutate body.txt, rebuild, compare.

Usage: python analysis/dogexp.py <name>            # run one named variant
       python analysis/dogexp.py                # run all variants
"""
import io, os, re, shutil, subprocess, sys

ROOT = 'D:/Gba'
TMPD = ROOT + '/analysis/tmp_mig2'
RECON = ROOT + '/recon/fomt_cn'
SRC = TMPD + '/dog_update.cc'
TMP = ROOT + '/src/_dog_update.cc'
OBJ = RECON + '/build/src/_dog_update.o'
REF = RECON + '/build/code_entities_cn.o'
BASE = io.open(TMPD + '/dog_base.cc', encoding='utf-8').read()

# (old, new) pairs applied to dog_update.cc
V = {}
V['base'] = []

V['wide_first'] = [('''    Box b0 = self->GetBox();
    bool wide = false;
    u32 in_map = map_id <= 8;
    wide = in_map && growth == 1;''',
'''    bool wide = false;
    u32 in_map = map_id <= 8;
    Box b0 = self->GetBox();
    wide = in_map && growth == 1;''')]

V['e0_late'] = [('''    void * e0 = VF40(game_object, 0);
    void * e1 = VF40(game_object, 0x4A);
    void * found = 0;''',
'''    void * e0;
    void * e1;
    void * found = 0;'''),
    ('''    if (!carried)
        goto L_080206EE;''', '''    e0 = VF40(game_object, 0);
    e1 = VF40(game_object, 0x4A);

    if (!carried)
        goto L_080206EE;''')]

V['e0_typed'] = [('    void * e0 = VF40(game_object, 0);\n    void * e1 = VF40(game_object, 0x4A);',
                  '    AEntity * e0 = (AEntity *)VF40(game_object, 0);\n    AEntity * e1 = (AEntity *)VF40(game_object, 0x4A);')]

V['e1_first'] = [('''    void * e0 = VF40(game_object, 0);
    void * e1 = VF40(game_object, 0x4A);''',
'''    void * e1 = VF40(game_object, 0x4A);
    void * e0 = VF40(game_object, 0);''')]

V['b0_after_e0'] = [('''    Box b0 = self->GetBox();
    bool wide = false;''', '''    bool wide = false;'''),
    ('''    void * e0 = VF40(game_object, 0);''', '''    Box b0 = self->GetBox();
    void * e0 = VF40(game_object, 0);''')]


V['found_flag_swap'] = [('''    void * found = 0;
    bool * flag = &self->unk_40;''', '''    bool * flag = &self->unk_40;
    void * found = 0;''')]

V['found_first'] = [('''    void * e0 = VF40(game_object, 0);
    void * e1 = VF40(game_object, 0x4A);
    void * found = 0;''', '''    void * found = 0;
    void * e0 = VF40(game_object, 0);
    void * e1 = VF40(game_object, 0x4A);''')]

V['flag_first'] = [('''    void * e0 = VF40(game_object, 0);
    void * e1 = VF40(game_object, 0x4A);
    void * found = 0;
    bool * flag = &self->unk_40;''', '''    bool * flag = &self->unk_40;
    void * e0 = VF40(game_object, 0);
    void * e1 = VF40(game_object, 0x4A);
    void * found = 0;''')]

V['found_flag_e0'] = [('''    void * e0 = VF40(game_object, 0);
    void * e1 = VF40(game_object, 0x4A);
    void * found = 0;
    bool * flag = &self->unk_40;''', '''    bool * flag = &self->unk_40;
    void * found = 0;
    void * e0 = VF40(game_object, 0);
    void * e1 = VF40(game_object, 0x4A);''')]

V['e0_r9'] = [('''    void * e0 = VF40(game_object, 0);''', '''    register void * e0 asm("r9") = VF40(game_object, 0);''')]

V['e0_r9b'] = [('''    void * e0 = VF40(game_object, 0);
    void * e1 = VF40(game_object, 0x4A);''', '''    register void * e0 asm("r9");
    void * e1;
    e0 = VF40(game_object, 0);
    e1 = VF40(game_object, 0x4A);''')]

def run(edits):
    text = BASE
    for a, b in edits:
        assert a in text, a[:60]
        text = text.replace(a, b)
    io.open(SRC, 'w', encoding='utf-8', newline='').write(text)
    shutil.copy(SRC, TMP)
    env = dict(os.environ, PATH='C:/msys64/usr/bin;' + os.environ['PATH'])
    targets = ['build/src/_dog_update.o']
    if not os.path.exists(REF):
        targets.insert(0, 'build/code_entities_cn.o')
    r = subprocess.run(['C:/msys64/usr/bin/make.exe', '-C', RECON] + targets,
                       capture_output=True, text=True, env=env)
    if r.returncode != 0:
        return 'COMPILE FAIL: ' + (r.stderr.strip().splitlines() or ['?'])[-1][:100]
    oc = 'C:/ARMGNU/bin/arm-none-eabi-objcopy.exe'
    def text_of(p):
        q = p + '.de.bin'
        subprocess.run([oc, '-O', 'binary', '--only-section=.text', p, q], check=True)
        d = open(q, 'rb').read()
        os.remove(q)
        return d
    a = text_of(OBJ)
    b = text_of(REF)[0x46C:0x46C + 0xC40]
    same = sum(1 for x, y in zip(a, b) if x == y)
    d = next((i for i in range(min(len(a), len(b))) if a[i] != b[i]), -1)
    od = subprocess.run(['C:/ARMGNU/bin/arm-none-eabi-objdump.exe', '-D', '-b', 'binary',
                         '-m', 'armv4t', '-M', 'force-thumb', OBJ], capture_output=True)
    od = subprocess.run(['C:/ARMGNU/bin/arm-none-eabi-objcopy.exe', '-O', 'binary',
                         '--only-section=.text', OBJ, OBJ + '.de2.bin'], capture_output=True)
    dd = subprocess.run(['C:/ARMGNU/bin/arm-none-eabi-objdump.exe', '-D', '-b', 'binary',
                         '-m', 'armv4t', '-M', 'force-thumb', OBJ + '.de2.bin'],
                        capture_output=True, text=True).stdout
    os.remove(OBJ + '.de2.bin')
    b0reg = '-'
    for line in dd.splitlines():
        m2 = re.match(r'^\s*([0-9a-f]+):\s+(?:[0-9a-f]{2,8}\s+)+(\S.*)$', line)
        if not m2:
            continue
        if 'mov' in m2.group(2) and 'r4' in m2.group(2) and ('r8' in m2.group(2) or 'r9' in m2.group(2)):
            b0reg = m2.group(2).strip()
            break
    return 'len %4d  same %4d  first +0x%03X  %s' % (len(a), same, max(d, 0), b0reg)


names = sys.argv[1:] or list(V)
for n in names:
    print('%-14s %s' % (n, run(V[n])))
