"""Estimate how many real functions sit inside each frozen symbol span."""
import re, subprocess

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
total = syms[-1][0] + 0x100

out = subprocess.run([OD, '-d', REF], capture_output=True, text=True).stdout
ins = []
for line in out.splitlines():
    m = re.match(r'^\s*([0-9a-f]+):\s+([0-9a-f]{4,8})\s+(\S.*)$', line)
    if m:
        ins.append((int(m.group(1), 16), m.group(3).strip()))

names = ['sub_0802FBFC', 'func_080204CC', 'sub_08030E0A', 'func_0802F0EC', 'func_0802E0FC',
         'func_08027BFC', 'func_080216BC', 'func_080238A8', 'func_08022C18', 'func_0802C2E0',
         'sub_0803192E', 'sub_08031A5E', 'sub_08031D74', 'sub_08031E0A', 'func_080299EC']
start = dict((n, o) for o, n in syms)
for n in names:
    off = start[n]
    end = min([o for o, m in syms if o > off] or [total])
    body = [(a, t) for a, t in ins if off <= a < end]
    # count prologues and returns
    pro = sum(1 for a, t in body if t.startswith('push') and 'lr' in t)
    ret = sum(1 for a, t in body if t.startswith('bx') and 'lr' in t)
    pops = sum(1 for a, t in body if t.startswith('pop') and 'pc' in t)
    bl = sum(1 for a, t in body if t.startswith('bl') or t.startswith('b.n'))
    print('%-22s 0x%05X span %5d  insns %4d  push+lr %3d  bx lr %3d  calls/branches %4d' %
          (n, off, end - off, len(body), pro, ret + pops, bl))
