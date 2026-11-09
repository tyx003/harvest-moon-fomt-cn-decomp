#!/usr/bin/env python
"""fix_drawpart_sched.py —— DrawPart(0x080035E0) 三处调度/寄存器选择修正。

ROM 编译器（Natsume 的 agbcc 构建）与 pret/agbcc 在本函数有三处生成
顺序/寄存器选择的差异，源码层无法稳定引导，按 fix_state_bb_tail.py
先例做机械等价变换（不改变语义，只重排/改名寄存器）：

1) id 表达式的操作数调度：
   agbcc:  ldrh r0,[r0,#0xc]; ldr r4,=off; add r2,r5,r4;
           ldr r2,[r2]; lsl r0,r0,#2
   ROM:    ldrh r2,[r0,#0xc]; ldr r4,=off; add r0,r5,r4;
           lsl r2,r2,#2; ldr r0,[r0]
   （数组指针加载推迟到移位之后；目标寄存器相应改名）

2) 虚调用实参 &out 的物化点：
   agbcc:  add r4,sp,#0x3c; ldr r3,[r3,#0x10]; add r0,r4,#0; bl ...
   ROM:    add r0,sp,#0x3c; ldr r3,[r3,#0x10]; bl ...
           ...; add r4,sp,#0x3c      ← r4 物化移到 memcpy 前
   （调用实参直接重物化，r4 留给 memcpy/结构拷贝共用）

3) 尾段嵌套调用的实参保持：
   agbcc:  bl 08928; ldr r1,[sp,#0x1c]; ...
   ROM:    bl 08928; mov r3,r0; ldr r0,[sp,#0x1c]; mov r1,r0; ...
           ...; mov r0,r3; mov r3,sp
   （嵌套调用结果先移入 r3 腾出 r0；arg1 经 r0 中转；arg0 在
   arg3 占用 r3 前取回）

用法：python fix_drawpart_sched.py <in.s> <out.s>
任何结构不符都以非零码失败（宁可断链也不产出错误 ROM）。
"""
import re
import sys


def die(msg):
    sys.stderr.write('fix_drawpart_sched: FATAL: %s\n' % msg)
    sys.exit(1)


def is_code(ln):
    """有效指令行（跳过标签、注释、.LM 调试行、空行）。"""
    s = ln.strip().rstrip('\r\n')
    if not s or s.endswith(':') or s.startswith('@') or s.startswith('.'):
        return None
    return s


def find_seq(lines, start, seq):
    """从 start 起按序匹配指令序列（忽略穿插的标签/空行）。
    返回 (首条指令行下标, 末条指令行下标)；不符返回 None。"""
    n = len(lines)
    for i in range(start, n):
        if is_code(lines[i]) != seq[0]:
            continue
        j = i
        ok = True
        for want in seq[1:]:
            j += 1
            while j < n and is_code(lines[j]) is None:
                j += 1
            if j >= n or is_code(lines[j]) != want:
                ok = False
                break
        if ok:
            return (i, j)
    return None


def main():
    if len(sys.argv) != 3:
        die('usage: fix_drawpart_sched.py <in.s> <out.s>')

    with open(sys.argv[1], 'rb') as f:
        raw = f.read()
    text = raw.decode('utf-8')
    lines = text.splitlines(keepends=True)

    # --- 1. id 表达式调度 ------------------------------------------------
    seq1 = ['ldrh\tr0, [r0, #0xc]',
            re.compile(r'^ldr\tr4, \.L\S+$'),
            'add\tr2, r5, r4',
            'ldr\tr2, [r2]',
            'lsl\tr0, r0, #0x2']
    i = None
    for k, ln in enumerate(lines):
        if is_code(ln) == seq1[0]:
            i = k
            break
    if i is None:
        die('patch1: ldrh r0, [r0, #0xc] 未找到')
    j = i
    for want in seq1[1:]:
        j += 1
        while j < len(lines) and is_code(lines[j]) is None:
            j += 1
        if j >= len(lines):
            die('patch1: 序列提前结束')
        got = is_code(lines[j])
        if isinstance(want, re.Pattern):
            if not want.match(got):
                die('patch1: 字面量行不符: %r' % lines[j])
        elif got != want:
            die('patch1: 序列不符 @%d: %r' % (j, lines[j]))
    lit_idx = i + 1
    while is_code(lines[lit_idx]) is None:
        lit_idx += 1
    lit = lines[lit_idx]                            # 保留字面量行
    end = j
    lines[i:end + 1] = [
        '\tldrh\tr2, [r0, #0xc]\n',
        lit,
        '\tadd\tr0, r5, r4\n',
        '\tlsl\tr2, r2, #0x2\n',
        '\tldr\tr0, [r0]\n',
    ]

    # --- 2. 虚调用实参 &out 物化点 ---------------------------------------
    seq2 = ['add\tr4, sp, #0x3c', 'ldr\tr3, [r3, #0x10]',
            'add\tr0, r4, #0', 'bl\t_call_via_r3']
    hit = find_seq(lines, i, seq2)
    if hit is None:
        die('patch2: vcall 实参序列未找到')
    a, b = hit
    lines[a:b + 1] = [
        '\tadd\tr0, sp, #0x3c\n',
        '\tldr\tr3, [r3, #0x10]\n',
        '\tbl\t_call_via_r3\n',
        '\tadd\tr4, sp, #0x3c\n',
    ]

    # --- 3. 尾段嵌套调用实参保持 -----------------------------------------
    k = None
    for n, ln in enumerate(lines):
        if is_code(ln) == 'bl\tfunc_08008928':
            k = n
            break
    if k is None:
        die('patch3: bl func_08008928 未找到')
    j = k + 1
    while is_code(lines[j]) is None:
        j += 1
    if is_code(lines[j]) != 'ldr\tr1, [sp, #0x1c]':
        die('patch3: bl 后首条指令不符: %r' % lines[j])
    lines[k + 1:j + 1] = [
        '\tmov\tr3, r0\n',
        '\tldr\tr0, [sp, #0x1c]\n',
        '\tmov\tr1, r0\n',
    ]
    # .Lxx: / mov r3, sp → mov r0, r3 + mov r3, sp
    m = None
    for n in range(k, len(lines)):
        if is_code(lines[n]) == 'mov\tr3, sp':
            m = n
            break
    if m is None:
        die('patch3: mov r3, sp 未找到')
    p = m - 1
    while p >= 0 and lines[p].strip() in ('', '\r'):
        p -= 1
    if p < 0 or not re.match(r'^\t?\.L\S+:\s*$', lines[p]):
        die('patch3: mov r3, sp 前一行不是标签: %r' % lines[p])
    lines[m:m + 1] = ['\tmov\tr0, r3\n', '\tmov\tr3, sp\n']

    out = ''.join(lines)
    if out == text:
        die('补丁未产生任何变化')
    with open(sys.argv[2], 'wb') as f:
        f.write(out.encode('utf-8'))


if __name__ == '__main__':
    main()
