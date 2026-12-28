"""learn.py -- 从编译失败里自动学维度约束

search.py 的 `//! require` / `//! forbid` 原本要人写。这个工具替你发现它们：
对模板做一轮「只编译、不比对」的采样，统计哪些维度取值（或哪些取值组合）
**从来没有编译通过过**，据此生成剪枝规则。

  python learn.py --template t/58A4.tmpl --addr 0x080258A4
  python learn.py --template t/58A4.tmpl --addr 0x080258A4 --limit 400 --write

--write 会把建议追加回模板（生成 .tmpl.learned 副本，不覆盖原文件）。
"""
import argparse
import itertools
import sys
from collections import Counter, defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import search as S  # noqa: E402


def main():
    ap = argparse.ArgumentParser(description='从编译失败里学习维度约束')
    ap.add_argument('--template', required=True)
    ap.add_argument('--addr', required=True)
    ap.add_argument('--limit', type=int, default=400, help='最多采样多少组（默认 400）')
    ap.add_argument('--min-obs', type=int, default=3, help='最少观测次数才下结论')
    ap.add_argument('--write', action='store_true', help='把建议写成 .learned 副本')
    args = ap.parse_args()

    text = Path(args.template).read_text(encoding='utf-8')
    tmpl = S.Template(text)
    addr = int(args.addr, 0)

    combos = list(itertools.product(*tmpl.axes)) if tmpl.axes else [()]
    combos = [c for c in combos
              if tmpl._ok({n: tmpl.dims[n].index(v) for n, v in c})]
    total = len(combos)
    step = max(1, total // args.limit)
    sample = combos[::step][:args.limit]
    print('模板 %s：理论 %d 组，采样 %d 组做编译探测' % (Path(args.template).name, total, len(sample)))

    # 预置前导：search.py 的 worker 通过 _init_worker 注入，这里要手动做同一件事
    S.PRELUDE_TXT = S.get_prelude()
    builder = S.Toolchain('learn')
    syms = tmpl.auto_syms(addr)

    unary = defaultdict(lambda: [0, 0])          # (dim, idx) -> [obs, ok]
    pair = defaultdict(lambda: [0, 0])           # (dim, i, dim2, i2) -> [obs, ok]
    dims = tmpl.used

    for n, combo in enumerate(sample, 1):
        body = tmpl.render(combo)
        idx = {d: tmpl.dims[d].index(v) for d, v in combo}
        got, err = builder.compile(body, addr, syms)
        okv = got is not None
        for d in dims:
            unary[(d, idx[d])][0] += 1
            unary[(d, idx[d])][1] += okv
        for a, b in itertools.combinations(dims, 2):
            pair[(a, idx[a], b, idx[b])][0] += 1
            pair[(a, idx[a], b, idx[b])][1] += okv
        if n % 50 == 0:
            print('  … %d/%d' % (n, len(sample)), file=sys.stderr)

    builder.cleanup()

    forbidden = [(d, i) for (d, i), (o, k) in unary.items()
                 if o >= args.min_obs and k == 0]
    # pair rules: 对每个 (A#i)，若某些 B#j 从未与它一起编译成功，要求 A#i -> B 只在可用的 j 上
    reqs = []
    by_a = defaultdict(dict)
    for (a, ia, b, ib), (o, k) in pair.items():
        if o < args.min_obs:
            continue
        by_a[(a, ia, b)].setdefault(ib, 0)
        by_a[(a, ia, b)][ib] += k
    for (a, ia, b), good in by_a.items():
        if (a, ia) in forbidden:
            continue
        allow = sorted(j for j, k in good.items() if k > 0)
        seen = sorted(good)
        if allow and len(allow) < len(seen):
            reqs.append((a, ia, b, allow))

    print()
    print('=== 学到的约束 ===')
    if not forbidden and not reqs:
        print('  没发现恒失败的取值组合（可能需要更多采样）')
        return 0
    for d, i in forbidden:
        print('  //! forbid = %s#%d        （%d 次观测，0 次编译成功）'
              % (d, i, unary[(d, i)][0]))
    for a, ia, b, allow in reqs:
        print('  //! require = %s#%d -> %s#%s'
              % (a, ia, b, ','.join(str(x) for x in allow)))

    if args.write:
        out = Path(args.template + '.learned')
        lines = text.splitlines()
        ins = max(i for i, l in enumerate(lines) if l.startswith('//!')) + 1
        add = ['//! forbid = %s#%d' % (d, i) for d, i in forbidden]
        add += ['//! require = %s#%d -> %s#%s'
                % (a, ia, b, ','.join(str(x) for x in allow))
                for a, ia, b, allow in reqs]
        lines[ins:ins] = add
        out.write_text('\n'.join(lines), encoding='utf-8')
        print('\n建议已写入 %s' % out.name)

    pruned = len(forbidden) and 0 or 0
    return 0


if __name__ == '__main__':
    sys.exit(main())
