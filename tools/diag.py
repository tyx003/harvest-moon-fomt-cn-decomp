"""diag.py -- 失败诊断器

给定目标地址和候选 C++，编译后与原始 ROM 逐指令对齐，输出：
  差异位置（开头/中间/结尾）· 差异类别 · 具体下一步建议

用法:
  python diag.py --addr 0x080258A4 --cand cand.cc
  python diag.py --addr 0x080258A4 --cand cand.cc --end 0x080258F8
"""
import argparse
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(r'D:\Gba')
RECON = ROOT / 'recon' / 'fomt_cn'
BASE = 0x08000000
OUT = ROOT / 'analysis' / 'out' / 'diag'
OUT.mkdir(parents=True, exist_ok=True)

sys.path.insert(0, str(ROOT / 'analysis'))
from hm.arm import decode_thumb  # noqa: E402

CPP = 'cpp'
CC1PLUS = str(ROOT / 'vendor' / 'agbcc' / 'bin' / 'agbcp.exe')
AS = 'arm-none-eabi-as'
OBJCOPY = 'arm-none-eabi-objcopy'
NM = 'arm-none-eabi-nm'

INCFLAGS = ['-I', str(ROOT / 'vendor' / 'agbcc' / 'include'),
            '-I', str(ROOT / 'vendor' / 'libagbc++'),
            '-I', str(ROOT / 'vendor' / 'libsix' / 'include')]
CPPFLAGS = INCFLAGS + ['-iquote', str(ROOT), '-iquote', str(ROOT / 'include'),
                       '-Wno-trigraphs', '-fno-exceptions']
CXXFLAGS = ['-quiet', '-fno-exceptions', '-fno-rtti', '-fvtable-thunks',
            '-g', '-mthumb-interwork', '-Wimplicit', '-Wparentheses', '-Werror',
            '-O2', '-fhex-asm']


def run(cmd, **kw):
    return subprocess.run(cmd, capture_output=True, text=True, errors='replace',
                          encoding='utf-8', **kw)


class Rom:
    def __init__(self):
        self.data = (RECON / 'rom' / 'HMCN_original.gba').read_bytes()

    def get(self, addr, n):
        o = addr - BASE
        return self.data[o:o + n]


def build(cand):
    s1 = OUT / 'd.i'
    s2 = OUT / 'd.s'
    s3 = OUT / 'd.o'
    r = run([CPP, *CPPFLAGS, str(cand)])
    if r.returncode:
        return None, 'cpp 失败:\n' + (r.stderr or '')[:800]
    s1.write_text(r.stdout, encoding='utf-8', errors='replace')
    r = run([CC1PLUS, *CXXFLAGS, '-o', str(s2), str(s1)])
    if r.returncode:
        return None, 'agbcp 失败:\n' + (r.stderr or r.stdout)[:1200]
    bash = 'C:/msys64/usr/bin/bash.exe'
    if not Path(bash).exists():
        bash = 'bash'
    run([bash, (ROOT / 'vendor' / 'align_sections.sh').as_posix(), s2.as_posix()])
    r = run([AS, '-mcpu=arm7tdmi', '-mthumb-interwork', str(s2), '-o', str(s3)])
    if r.returncode:
        return None, 'as 失败:\n' + (r.stderr or '')[:800]
    run([OBJCOPY, '-O', 'binary', '--only-section=.text', str(s3), str(OUT / 'd.bin')])
    blob = (OUT / 'd.bin').read_bytes()
    r = run([NM, '-n', str(s3)])
    offs = {}
    for line in r.stdout.splitlines():
        p = line.split()
        if len(p) == 3 and p[2].startswith('func_'):
            offs[p[2]] = int(p[0], 16)
    return (blob, offs), None


def disasm(buf, addr, n):
    """decode the first n bytes of buf as Thumb, addressed from addr"""
    out, i = [], 0
    shim = _Shim(buf, addr)
    while i + 1 < len(buf) and i < n:
        try:
            size, text = decode_thumb(shim, addr + i)
        except Exception:
            break
        out.append((addr + i, size, text))
        i += size
    return out


class _Shim:
    """minimal Rom-like object the decoder accepts (needs .u16/.has/.bytes_at)"""
    def __init__(self, data, base):
        self.data = data
        self.base = base
        self.size = len(data)

    def has(self, addr, n):
        o = addr - self.base
        return 0 <= o and o + n <= len(self.data)

    def bytes_at(self, addr, n):
        o = addr - self.base
        return self.data[o:o + n]

    def u16(self, addr):
        o = addr - self.base
        if o < 0 or o + 2 > len(self.data):
            raise IndexError(addr)
        return self.data[o] | (self.data[o + 1] << 8)


TYPE_PAIRS = {
    ('ldrb', 'ldrh'): '字段宽度/结构体填充：ROM 用半字载入，你的候选收窄成字节载入。检查字段类型是否 u16、结构体填充是否让字段落在正确偏移',
    ('ldrh', 'ldrb'): '字段宽度：候选用了半字载入但 ROM 是字节。把字段改成 u8，或检查是否应为位域',
    ('bgt', 'bhi'): '符号性：ROM 是有符号比较，候选按无符号比较。把判别值改成 i32/有符号类型',
    ('bhi', 'bgt'): '符号性：候选有符号而 ROM 无符号。改用 u32',
    ('blt', 'bcc'): '符号性：把判别值改成有符号类型（i32）',
    ('bcc', 'blt'): '符号性：改用无符号类型（u32）',
    ('ble', 'bls'): '符号性：把判别值改成有符号类型（i32）',
    ('bls', 'ble'): '符号性：改用无符号类型（u32）',
    ('bge', 'bcs'): '符号性：把判别值改成有符号类型（i32）',
    ('bcs', 'bge'): '符号性：改用无符号类型（u32）',
    ('movs', 'negs'): '常量折叠：ROM 用运行时取负（negs），说明源码是 `-x` 或 `~x` 的运行时形式，被编译器折成了常量立即数。试 `-v`、`~v` 或引入变量阻断折叠',
    ('negs', 'movs'): '常量折叠：候选生成了运行时 negs，ROM 是折叠后的常量。把表达式写成编译期可算的形式',
}


def norm(text):
    parts = text.split(None, 1)
    mnem = parts[0] if parts else ''
    rest = parts[1] if len(parts) > 1 else ''
    regs, imms = [], []
    for t in rest.replace(',', ' ').replace('[', ' ').replace(']', ' ').split():
        t = t.strip()
        if not t:
            continue
        if t.startswith('#') or t[:1].isdigit() or t.startswith('-') or t.startswith('0x'):
            imms.append(t)
        elif re.fullmatch(r'r\d+|sp|lr|pc|fp|ip|sl|sb', t):
            regs.append(t)
        else:
            imms.append(t)
    return mnem, tuple(regs), tuple(imms)


def lcs(a, b):
    n, m = len(a), len(b)
    t = [[0] * (m + 1) for _ in range(n + 1)]
    for i in range(n - 1, -1, -1):
        for j in range(m - 1, -1, -1):
            t[i][j] = t[i + 1][j + 1] + 1 if a[i] == b[j] else max(t[i + 1][j], t[i][j + 1])
    pairs, i, j = [], 0, 0
    while i < n and j < m:
        if a[i] == b[j]:
            pairs.append((i, j)); i += 1; j += 1
        elif t[i + 1][j] >= t[i][j + 1]:
            i += 1
        else:
            j += 1
    return pairs


def main():
    ap = argparse.ArgumentParser(description='失败诊断：看候选和 ROM 差在哪、该怎么改')
    ap.add_argument('--addr', required=True)
    ap.add_argument('--cand', required=True)
    ap.add_argument('--end', help='结束地址（默认按下一个符号）')
    args = ap.parse_args()

    addr = int(args.addr, 0)
    res, err = build(Path(args.cand))
    if err:
        print('[编译失败] ' + err)
        return 2
    blob, offs = res
    name = 'func_%08X' % addr
    if name not in offs:
        print('[错误] 候选里没有 %s（函数名必须是 func_XXXXXXXX）' % name)
        return 2
    off = offs[name]

    rom = Rom()
    if args.end:
        end = int(args.end, 0)
        want_n = end - addr
    else:
        # take the function length from the candidate object: next symbol - this
        others = sorted(v for v in offs.values() if v > off)
        size = (others[0] - off) if others else (len(blob) - off)
        want_n = size
        end = addr + size
    want_buf = rom.get(addr, want_n)
    got_buf = blob[off:off + want_n]

    if got_buf == want_buf:
        print('一致：%s 候选与原始 ROM 逐字节相同。' % name)
        return 0

    W = disasm(want_buf, addr, want_n)
    G = disasm(got_buf, addr, want_n)
    wk = [norm(t) for _, _, t in W]
    gk = [norm(t) for _, _, t in G]
    pairs = lcs([k[0] for k in gk], [k[0] for k in wk])

    diffs = []
    bl_unresolved = 0
    gi = wi = 0
    for i, j in pairs:
        while gi < i:
            diffs.append(('extra', gi, None)); gi += 1
        while wi < j:
            diffs.append(('missing', None, wi)); wi += 1
        bl_unresolved += 1 if gk[i][0] in ('bl', 'blx') else 0
        if gk[i][0] in ('bl', 'blx'):
            # 未钉桩的候选里 bl 目标是占位符，只比助记符
            gi, wi = i + 1, j + 1
            continue
        if gk[i][1] != wk[j][1] or gk[i][2] != wk[j][2]:
            diffs.append(('same-mnem', i, j))
        gi, wi = i + 1, j + 1
    while gi < len(G):
        diffs.append(('extra', gi, None)); gi += 1
    while wi < len(W):
        diffs.append(('missing', None, wi)); wi += 1

    total = max(len(W), len(G))
    if bl_unresolved:
        print('  注：%d 处 bl 的目标未解析（候选未钉桩），只比对了助记符' % bl_unresolved)
    print('=== 差异概况 ===')
    print('  ROM 指令 %d 条 / 候选 %d 条 / 差异点 %d 处' % (len(W), len(G), len(diffs)))
    kinds = {'extra': 0, 'missing': 0, 'reg': 0, 'imm': 0}
    for k, i, j in diffs:
        if k != 'same-mnem':
            kinds[k] += 1
        else:
            kinds['reg' if gk[i][1] != wk[j][1] else 'imm'] += 1
    print('  多出 %d 条 / 缺少 %d 条 / 寄存器不同 %d 处 / 立即数不同 %d 处'
          % (kinds['extra'], kinds['missing'], kinds['reg'], kinds['imm']))
    print()

    # ---- 位置判断
    first = diffs[0]
    if first[0] == 'extra':
        pos = '开头（第 %d 条就是多出来的）' % first[1]
    elif first[0] == 'missing':
        pos = '开头（第 %d 条就缺了）' % first[2]
    else:
        idx = first[1]
        ratio = idx / max(1, total)
        pos = ('开头' if ratio < 0.25 else '中间' if ratio < 0.75 else '结尾') + \
              '（第 %d/%d 条）' % (idx, total)
    print('=== 第一处差异 ===')
    print('  位置：' + pos)
    if first[0] == 'same-mnem':
        i, j = first[1], first[2]
        print('  ROM : %s' % W[j][2])
        print('  候选: %s' % G[i][2])
    elif first[0] == 'extra':
        print('  候选多出: %s' % G[first[1]][2])
    else:
        print('  ROM 有而候选没有: %s' % W[first[2]][2])
    print()

    # ---- 诊断（以"第一处差异的性质"为主判据）
    print('=== 诊断与建议 ===')
    advice = []

    def is_reg_only(d):
        return d[0] == 'same-mnem' and gk[d[1]][1] != wk[d[2]][1] and gk[d[1]][2] == wk[d[2]][2]

    def is_imm_only(d):
        return d[0] == 'same-mnem' and gk[d[1]][2] != wk[d[2]][2]

    if not diffs:
        advice.append('指令流一致但字节不同 → 检查对齐填充或字面池内容（数据符号地址可能不同）')
    elif len(diffs) == 1 and is_imm_only(first):
        i, j = first[1], first[2]
        pair = (wk[j][0], gk[i][0])
        advice.append(TYPE_PAIRS.get(pair,
                      '只有一条指令的操作数不同 → 常量值 / 字段偏移 / 符号性。核对结构体布局与类型'))
    elif (kinds['extra'] + kinds['missing']) > total * 0.15:
        # 块序/结构不同时，第一处差异往往只是"某个 bl 的目标寄存器"，
        # 完全不具代表性。先用结构差异度把这种情况拦下来。
        advice.append('指令条数错位较多（多出 %d / 缺少 %d，占 %.0f%%）→ 这是**块序或控制流结构**不同，'
                      '不是寄存器问题。不要被第一处差异误导；'
                      '对照反汇编看分支的摆放顺序（if/else 谁在外、switch 的 case 顺序、'
                      'return 是否该合并成共享尾块）'
                      % (kinds['extra'], kinds['missing'],
                         100.0 * (kinds['extra'] + kinds['missing']) / max(1, total)))
    elif is_reg_only(first):
        i, j = first[1], first[2]
        wm = wk[j][0]
        if wm in ('lsls', 'lsrs', 'asrs'):
            advice.append('移位指令的目标寄存器不同 → 这是"同一表达式被 CSE 掉 / 未被 CSE"的典型信号。'
                          'ROM 用独立寄存器保存中间值，说明原文里这个值被复用了；'
                          '试着把它赋给一个局部变量再用，或拆到两个基本块里')
        else:
            advice.append('第一处差异只有寄存器编号 → 代码形状已经对了，不要改写法。'
                          '改局部变量声明顺序 / 增减中间变量 / 改变某个常量的引用次数')
        if (kinds['reg'] and kinds['imm'] == 0
                and kinds['extra'] == 0 and kinds['missing'] == 0
                and len(diffs) == kinds['reg']):
            advice.append('整段只有寄存器不同 → 纯分配问题，搜索源码写法不会有效果')
    elif kinds['extra'] or kinds['missing']:
        tail = [d for d in diffs
                if (d[1] is not None and d[1] > total * 0.75)
                or (d[2] is not None and d[2] > total * 0.75)]
        if tail and len(tail) >= len(diffs) * 0.6:
            advice.append('长度不同且差异集中在结尾 → 收尾形态：'
                          '①返回值被当临时槽（用独立局部 + 独立 return）'
                          '②多个 return 该合并成共享尾部块'
                          '③尾声 pop {rX} 是否符合返回类别（r0=void / r1=标量 / r2=结构体）')
        else:
            advice.append('长度不同且差异分散 → 某一句的表达式形状不对：'
                          '检查是否漏语句、循环形式（for/while）、三元式 vs if')
    elif kinds['imm']:
        advice.append('立即数不同 → 常量值 / 字段偏移 / 符号性。'
                      '核对结构体偏移与填充；若涉及地址，检查数据符号是否用 .set 给了真实 CN 地址')
    else:
        advice.append('指令种类不同 → 改成 C 写法：类型宽度、控制流形态、中间变量')

    if first[0] in ('extra', 'missing') or (first[0] == 'same-mnem' and first[1] < 2):
        advice.append('差异出现在最前面 → 优先怀疑函数签名（参数个数/类型）和第一个表达式')

    if (kinds['extra'] + kinds['missing']) > total * 0.15:
        advice.append('注：本次「第一处差异」区块仅供参考 —— 结构错位时它通常不是真正的根因')

    for a in advice:
        print('  · ' + a)
    return 1


if __name__ == '__main__':
    sys.exit(main())
