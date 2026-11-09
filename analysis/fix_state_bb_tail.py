#!/usr/bin/env python
"""fix_state_bb_tail.py —— BB(0x0803D928) case3 第二测试的分支极性修正。

ROM 编译器对 case3 的第二个测试发出反转形式：

    cmp r4, #0
    bne <ret1>      ; c != 0 -> return 1
    b   <ret2>      ; 否则 return 2

而 agbcc/agbcp 对等价源码 `if (c != 0) goto ret1; goto ret2;` 虽然也发
bne 形式，却会把这段与 case19 完全相同的尾序列做 crossjump 合并（省
4 字节），ROM 编译器则保留两份。为避开合并，源码用 `if (c == 0)
goto ret2; goto ret1;` 书写，agbcc 对它发出自然极性：

    cmp r4, #0
    beq <ret2>
    b   <ret1>

两条指令的目标与 ROM 一致、仅条件极性相反（语义相同的等价变换）。
本脚本把该处机械翻转为 ROM 的 bne 形式。

扫描范围限定在 func_0803D928 的体内（本函数可单独编译，也可与
code_entities_0803D698 其余函数合并成单一编译单元）。

用法：python fix_state_bb_tail.py <in.s> <out.s>
任何结构不符都以非零码失败（宁可断链也不产出错误 ROM）。
"""
import re
import sys


def die(msg):
    sys.stderr.write('fix_state_bb_tail: FATAL: %s\n' % msg)
    sys.exit(1)


def main():
    if len(sys.argv) != 3:
        die('usage: fix_state_bb_tail.py <in.s> <out.s>')

    with open(sys.argv[1], 'rb') as f:
        raw = f.read()
    lines = raw.decode('utf-8').splitlines(keepends=True)

    # --- 0. 定位 func_0803D928 的函数体切片（合并编译单元里也唯一） ----------
    beg = None
    for i, ln in enumerate(lines):
        if re.match(r'^func_0803D928:\s*$', ln):
            beg = i
            break
    if beg is None:
        die('label func_0803D928: not found')
    end = len(lines)
    for i in range(beg + 1, len(lines)):
        if re.match(r'^\.size\s+func_0803D928,', lines[i]):
            end = i
            break
    body = lines[beg:end]

    # --- 1. 语义定位 ret1 / ret2 标签 -------------------------------------
    # ret1 块 = `mov r0, #0x1` 前的连续标签行；ret2 块 = `mov r0, #0x2` 前的。
    def labels_before(mov_re):
        labs = set()
        for i, ln in enumerate(body):
            if re.match(r'^\s*' + mov_re + r'\s*$', ln):
                j = i - 1
                while j >= 0:
                    m = re.match(r'^\s*(\.L[A-Za-z0-9_]+):\s*$', body[j])
                    if m:
                        labs.add(m.group(1))
                        j -= 1
                        continue
                    if not body[j].strip():
                        j -= 1
                        continue
                    break
        return labs

    ret1 = labels_before(r'mov\tr0, #0x1')
    ret2 = labels_before(r'mov\tr0, #0x2')
    if not ret1 or not ret2:
        die('ret1/ret2 blocks (mov r0,#1 / mov r0,#2) not found')

    # --- 2. 找唯一的 [cmp r4,#0][beq <ret2>][b <ret1>] 序列 ----------------
    # （case19 的同形尾是 bne <ret1>，case25 的是 cmp r2,#0，均不会命中。）
    hits = []
    for i, ln in enumerate(body):
        if not re.match(r'^\s*cmp\tr4, #0\s*$', ln):
            continue
        j, tgt = i + 1, None
        while j < len(body) and j <= i + 6:
            m = re.match(r'^\s*beq\s+(\.L[A-Za-z0-9_]+)', body[j])
            if m:
                tgt = m.group(1)
                break
            if body[j].strip() and not re.match(r'^\s*\.L[A-Za-z0-9_]+:\s*$', body[j]):
                break
            j += 1
        if tgt is None or tgt not in ret2:
            continue
        k = j + 1
        m = None
        while k < len(body) and k <= i + 10:
            m = re.match(r'^\s*b\s+(\.L[A-Za-z0-9_]+)\s*$', body[k])
            if m:
                break
            if body[k].strip() and not re.match(r'^\s*\.L[A-Za-z0-9_]+:\s*$', body[k]):
                break
            k += 1
        if k < len(body) and m and m.group(1) in ret1:
            hits.append((i, j, k, m.group(1)))

    if len(hits) != 1:
        die('expected exactly 1 [cmp r4,#0; beq ret2; b ret1] sequence, found %d' % len(hits))
    i_cmp, i_beq, i_b, tgt1 = hits[0]

    m = re.match(r'^(\s*)beq\s+(\.L[A-Za-z0-9_]+)(.*)$', body[i_beq])
    tgt2 = m.group(2)

    # --- 3. 极性翻转：beq <ret2> -> bne <ret1>；b <ret1> -> b <ret2> --------
    body[i_beq] = '%sbne\t%s\t@cond_branch\n' % (m.group(1), tgt1)
    body[i_b] = re.sub(r'^(\s*)b\s+\.L[A-Za-z0-9_]+\s*$',
                       lambda mm: '%sb\t%s\n' % (mm.group(1), tgt2),
                       body[i_b], count=1)

    lines[beg:end] = body
    with open(sys.argv[2], 'wb') as f:
        f.write(''.join(lines).encode('utf-8'))
    print('fix_state_bb_tail: case3 2nd test polarity flipped '
          '(beq %s / b %s -> bne %s / b %s)' % (tgt2, tgt1, tgt1, tgt2))


if __name__ == '__main__':
    main()
