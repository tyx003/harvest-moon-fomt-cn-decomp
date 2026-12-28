"""inventory.py -- 剩余函数清单 + §7.5 排期体检

对 code_entities.cc 里每个还没反编译的 asm 块，从 ROM 反汇编统计四个指标，
按 decSkill §7.5 给出"值得攻 / 低优先 / 跳过"的建议。

用法：
  python inventory.py              # 全部剩余
  python inventory.py --top 20     # 只列前 20 个推荐
  python inventory.py --json       # 机器可读
"""
import argparse
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(r'D:\Gba')
SRC = ROOT / 'src' / 'code_entities.cc'
ELF = ROOT / 'recon' / 'fomt_cn' / 'hmcn.elf'
ROM = ROOT / 'recon' / 'fomt_cn' / 'rom' / 'HMCN_original.gba'
BASE = 0x08000000

sys.path.insert(0, str(ROOT / 'analysis'))
from hm.arm import decode_thumb  # noqa: E402

# 已判定不值得攻的（多跳转表状态机）
SKIP = {
    'func_0802A31C': '6 项跳转表 + 9 次 _call_via_r1',
    'func_0802A574': '两张跳转表（6 项 + 40+ 项），326 指令',
    'func_0802B808': 'mov pc,r0 5 分支跳表 + 位域 RMW 状态机',
}
# 已知有明确卡点、值得直接接手的
HOT = {
    'func_0802AFF4': '340/340 字节，只差溢出集合（&u 抢 r9）',
    'func_0802AC38': '432/432 字节，前 0x3C 全同；差 4 处内联 tile 查找',
    'func_0802D984': '同族有 3 个已 MATCH；需 `u8 m` 钉常量',
    'func_0802D740': '语义 100% 还原、同长 584B；差栈槽顺序',
    'func_080244B8': '语义全解出；差栈帧 76 vs 92（ROM 有 5 个 delta 槽）',
    'func_0802D330': '未探明',
}


class Shim:
    def __init__(self, d):
        self.data = d

    def has(self, a, n):
        return 0 <= a and a + n <= len(self.data)

    def bytes_at(self, a, n):
        return self.data[a:a + n]

    def u16(self, a):
        return self.data[a] | (self.data[a + 1] << 8)



def block_sizes(text):
    """返回 {func_name: 该函数自己 asm 块里的指令字节数}。

    符号差分法（下一个已知符号 - 本符号）会把后面**冻结的 .byte 函数**算进来，
    实测 func_0802B200 标 1152 字节、真身只有 176 字节。这里直接从源码的 asm 块量。
    """
    sizes = {}
    lines = text.splitlines()
    i = 0
    while i < len(lines):
        if 'asm(' not in lines[i]:
            i += 1
            continue
        j = i
        while j < len(lines) and not re.search(r'\);\s*$', lines[j]):
            j += 1
        blk = '\n'.join(lines[i:j + 1])
        m = re.search(r'\.globl\s+(func_[0-9A-Fa-f]{8})', blk)
        if m:
            body = blk[m.end():]
            n_b = sum(len(re.findall(r'\\x[0-9A-Fa-f]{2}', ln)) for ln in body.splitlines())
            n_short = len(re.findall(r'\.short\s', body))
            n_4byte = len(re.findall(r'\.4byte\s', body))
            n_code = 0
            for ln in body.splitlines():
                s = ln.strip()
                if not s.startswith('"'):
                    continue
                inner = s.strip('",;').strip()
                if not inner or inner.startswith('.'):
                    continue
                if re.match(r'^[a-zA-Z][a-zA-Z0-9_.]*\s', inner) or re.match(r'^[a-zA-Z][a-zA-Z0-9_.]*$', inner):
                    n_code += 1
            sizes[m.group(1)] = n_b + n_short * 2 + n_4byte * 4 + n_code * 2
        i = j + 1
    return sizes


def disasm_range(rom, addr, size):
    sh = Shim(rom)
    out, off = [], addr - BASE
    end = off + size
    while off + 1 < end:
        try:
            n, text = decode_thumb(sh, off)
        except Exception:
            break
        out.append(text)
        off += n
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--top', type=int, default=0)
    ap.add_argument('--json', action='store_true')
    args = ap.parse_args()

    SRC_FILES = sorted(Path(r'D:\Gba\src').glob('*.cc'))
    text = '\n'.join(f.read_text(encoding='utf-8', errors='replace')
                      for f in SRC_FILES)
    lines = text.splitlines()

    frozen = set()
    for i, l in enumerate(lines):
        m = re.search(r'\.globl\s+(func_[0-9A-Fa-f]{8})', l)
        if not m:
            continue
        seg = []
        for j in range(i, min(i + 40, len(lines))):
            if j > i and re.search(r'\.globl', lines[j]):
                break
            seg.append(lines[j])
        if any('.byte' in s for s in seg):
            frozen.add(m.group(1))

    names = [m.group(1) for m in re.finditer(r'\.globl\s+(func_[0-9A-Fa-f]{8})', text)]
    blk_size = block_sizes(text)
    nm = subprocess.run(['arm-none-eabi-nm', '-n', str(ELF)],
                        capture_output=True, text=True, errors='replace',
                        encoding='utf-8').stdout
    addr = {}
    for l in nm.splitlines():
        q = l.split()
        if len(q) == 3 and q[1] in 'Tt':
            try:
                addr[q[2]] = int(q[0], 16)
            except ValueError:
                pass
    alls = sorted(addr.items(), key=lambda kv: kv[1])
    pos = {n: i for i, (n, a) in enumerate(alls)}

    rom = ROM.read_bytes()
    rows = []
    for n in dict.fromkeys(names):
        a = addr.get(n)
        if a is None:
            continue
        i = pos[n]
        nxt = alls[i + 1][1] if i + 1 < len(alls) else a
        rows.append((nxt - a, a, n, n in frozen))
    rows.sort()
    work = [r for r in rows if not r[3]]

    out = []
    for size, a, n, _ in work:
        # 符号差分可能把后面冻结的 .byte 函数吞进来，用源码块尺寸校正
        src_sz = blk_size.get(n, 0)
        frozen_tail = size >= 64 and src_sz > 0 and src_sz < size * 0.8
        if frozen_tail:
            size = src_sz
        ins = disasm_range(rom, a, size)
        n_bl = sum(1 for t in ins if re.match(r'\b(bl|blx)\b', t))
        n_via = sum(1 for t in ins if '_call_via' in t or re.search(r'bl\s+0x080d3[0-9a-f]{3}', t))
        frame = 0
        m = re.search(r'sub\s+sp,\s*#(\d+)', ' | '.join(ins))
        if m:
            frame = int(m.group(1))
        # 跳转表：找以 ldc/ldr pc 引用、且后随连续地址字的位置 —— 用 ROM 字节粗判
        raw = rom[a - BASE:a - BASE + size]
        # 跳转表：连续 ≥4 个落在 ROM 区的地址字，按最长连续段计
        addrs = []
        for k in range(0, len(raw) - 4, 4):
            w = int.from_bytes(raw[k:k + 4], 'little')
            addrs.append(0x08000000 <= w < 0x08800000)
        n_tbl, run = 0, 0
        for ok in addrs:
            run = run + 1 if ok else 0
            n_tbl = max(n_tbl, run)
        if n_tbl < 4:
            n_tbl = 0
        verdict = '攻'
        if n in SKIP:
            verdict = '跳过'
        elif n_tbl >= 8:
            verdict = '跳过'          # 7.5 1: 表项 >= 8 -> 巨型状态机
        elif n_tbl >= 4:
            verdict = '低优先'
        elif n_bl >= 20 and n_via >= 8:
            verdict = '低优先'
        elif frame >= 0x30:
            verdict = '低优先'
        if n in HOT:
            verdict = '攻★'
        out.append({
            'addr': '0x%08X' % a, 'name': n, 'size': size,
            'ins': len(ins), 'ins_ub': bool(n_tbl), 'tbl': n_tbl,
            'bl': n_bl, 'via': n_via,
            'frame': frame, 'ptr_words': n_tbl,
            'verdict': verdict,
            'frozen_tail': frozen_tail,
            'note': (HOT.get(n) or SKIP.get(n, '')) + ('  [后面跟冻结 .byte，尺寸已按源码块校正]' if frozen_tail else ''),
        })

    order = {'攻★': 0, '攻': 1, '低优先': 2, '跳过': 3}
    out.sort(key=lambda r: (order[r['verdict']], r['size']))

    if args.json:
        print(json.dumps(out, ensure_ascii=False, indent=1))
        return 0

    sel = out[:args.top] if args.top else out
    print('%-12s %-18s %5s %6s %4s %4s %4s %6s  %s'
          % ('地址', '名字', '字节', '指令', '表项', 'bl', '间调', '栈帧', '建议'))
    print('-' * 104)
    for r in sel:
        ins_s = ('%d+' % r['ins']) if r.get('ins_ub') else str(r['ins'])
        print('%-12s %-18s %5d %6s %4d %4d %4d %6d  %s%s'
              % (r['addr'], r['name'], r['size'], ins_s, r['tbl'], r['bl'], r['via'],
                 r['frame'], r['verdict'],
                 ('  — ' + r['note']) if r['note'] else ''))
    print()
    print('注：指令数带 + 号 = 含跳转表数据，是上限；「表项」= 最长连续地址字段长度，'
          '≥4 才算跳转表')
    print()
    from collections import Counter
    c = Counter(r['verdict'] for r in out)
    print('合计 %d 个：攻★ %d / 攻 %d / 低优先 %d / 跳过 %d'
          % (len(out), c['攻★'], c['攻'], c['低优先'], c['跳过']))
    return 0


if __name__ == '__main__':
    sys.exit(main())
