"""Anatomy of the biggest frozen functions (objdump based)."""
import re, subprocess, sys

ROOT = 'D:/Gba'
REF = ROOT + '/recon/fomt_cn/build/code_entities_cn.o'
OD = 'C:/ARMGNU/bin/arm-none-eabi-objdump.exe'
NM = 'C:/ARMGNU/bin/arm-none-eabi-nm.exe'

syms = []
for line in subprocess.run([NM, '--defined-only', REF], capture_output=True, text=True).stdout.splitlines():
    p = line.split()
    if len(p) == 3:
        syms.append((int(p[0], 16), p[2]))
syms.sort()
start = dict((n, o) for o, n in syms)

targets = sys.argv[1:] or ['sub_0802FBFC', 'func_0802F0EC', 'func_0802E0FC', 'func_08027BFC',
                           'func_080216BC', 'func_080238A8', 'func_08022C18', 'func_080204CC']
for name in targets:
    off = start[name]
    nxt = min([o for o, m in syms if o > off])
    out = subprocess.run([OD, '-d', '--start-address=%d' % off, '--stop-address=%d' % nxt, REF],
                         capture_output=True, text=True).stdout
    calls = {}
    jt = 0
    prologues = 0
    n_insn = 0
    for line in out.splitlines():
        m = re.match(r'^\s*[0-9a-f]+:\s+(?:[0-9a-f]{2,8}\s+)+(\S.*)$', line)
        if not m:
            continue
        t = ' '.join(m.group(1).split())
        n_insn += 1
        if t.startswith('bl ') or t.startswith('b.n ') or t.startswith('b '):
            mm = re.search(r'<([^>]+)>', t)
            if mm and t.startswith('bl'):
                tgt = mm.group(1)
                calls[tgt] = calls.get(tgt, 0) + 1
        if t.startswith('mov pc'):
            jt += 1
        if t.startswith('push') and 'lr' in t:
            prologues += 1
    top = sorted(calls.items(), key=lambda kv: -kv[1])[:8]
    print('%-16s 0x%05X %5d bytes  %4d insns  prologues %d  jumptables %d' %
          (name, off, nxt - off, n_insn, prologues, jt))
    print('    calls:', ', '.join('%s x%d' % (k, v) for k, v in top))
