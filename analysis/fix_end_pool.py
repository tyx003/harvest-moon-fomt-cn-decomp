#!/usr/bin/env python
"""fix_end_pool.py —— 把 agbcc 生成的函数尾字面池重排成 ROM 编译器的布局。

agbcc 的 thumb_reorg/find_barrier 在整条 RTL 末尾自建 barrier（因为直线函数
流里没有现成 barrier，而 epilogue 是 FUNCTION_EPILOGUE 文本、不属于 RTL），
于是函数尾变成：

    ...body...
    b   .Lret            <- 2 字节跳过池
    .align 2, 0
.Lpool:
    .word ...            <- 字面池
.Lret:
    pop ... / bx r1      <- epilogue（在所有 RTL 之后输出）

而本 ROM 的编译器把 epilogue 作为 RTL 发出，池 dump 在其后的 barrier 处：

    ...body...
    pop ... / bx r1
    .align 2, 0
.Lpool:
    .word ...

本脚本做纯机械文本重排：删掉跳池的 b 指令，把 [.align + 池标签 + .word ...]
整体移到 epilogue 的 bx r1 之后。标签随池移动，正文的 ldr .Lpool+N 引用
不变；汇编器重定位后与 ROM 布局逐字节一致。

用法：python fix_end_pool.py <in.s> <out.s>
任何结构不符都以非零码失败（宁可断链也不产出错误 ROM）。
"""
import re
import sys


def die(msg):
    sys.stderr.write('fix_end_pool: FATAL: %s\n' % msg)
    sys.exit(1)


def main():
    if len(sys.argv) != 3:
        die('usage: fix_end_pool.py <in.s> <out.s>')

    with open(sys.argv[1], 'rb') as f:
        raw = f.read()
    lines = raw.decode('utf-8').splitlines(keepends=True)

    # --- 1. 唯一的“裸跳转”行：b	.Lxxx（跳池指令）-----------------------------
    b_idx = None
    target = None
    for i, ln in enumerate(lines):
        m = re.match(r'^\s*b\s+(\.L\S+)\s*$', ln)
        if m:
            if b_idx is not None:
                die('found multiple bare branches (b .L...) at lines %d and %d'
                    % (b_idx + 1, i + 1))
            b_idx, target = i, m.group(1)
    if b_idx is None:
        die('no branch-over-pool (b .Lxxx) found')

    # 跳转目标在全文中应只出现两次：b 指令 + 标签定义
    pat = re.compile(re.escape(target) + r'\b')
    refs = [i for i, ln in enumerate(lines) if pat.search(ln)]
    if len(refs) != 2 or refs[0] != b_idx:
        die('branch target %s referenced unexpectedly (lines %s)'
            % (target, [r + 1 for r in refs]))

    # --- 2. 向后扫描：可选标签行 → .align → 池标签 → .word* → 目标标签行 -------
    j = b_idx + 1
    while re.match(r'^\s*\.L\S+:\s*$', lines[j]):
        j += 1
    if not re.match(r'^\s*\.align\s', lines[j]):
        die('expected .align at line %d, got %r' % (j + 1, lines[j]))
    align_i = j
    j += 1
    if not re.match(r'^\s*\.L\S+:\s*$', lines[j]):
        die('expected pool label at line %d, got %r' % (j + 1, lines[j]))
    j += 1
    n_words = 0
    while re.match(r'^\s*\.word\s', lines[j]):
        n_words += 1
        j += 1
    if n_words == 0:
        die('empty literal pool')
    if not re.match(r'^\s*' + re.escape(target) + r':\s*$', lines[j]):
        die('expected branch-target label at line %d, got %r'
            % (j + 1, lines[j]))
    tgt_i = j

    # --- 3. epilogue：目标标签之后直到 bx r1（含）------------------------------
    j = tgt_i + 1
    while j < len(lines) and not re.match(r'^\s*bx\s+r1\s*$', lines[j]):
        j += 1
    if j >= len(lines):
        die('no "bx r1" after pool')
    bx_i = j

    # --- 4. 重排：去掉 b 行，epilogue 前移，池整体后移 --------------------------
    out = (lines[:b_idx]
           + lines[b_idx + 1:align_i]      # 中间的纯标签行（.L6: 等），原位保留
           + lines[tgt_i:bx_i + 1]         # 目标标签 + epilogue + bx r1
           + lines[align_i:tgt_i]          # [.align + 池标签 + .word...] 后移
           + lines[bx_i + 1:])

    with open(sys.argv[2], 'wb') as f:
        f.write(''.join(out).encode('utf-8'))
    print('fix_end_pool: moved %d pool words after epilogue (was line %d)'
          % (n_words, b_idx + 1))


if __name__ == '__main__':
    main()
