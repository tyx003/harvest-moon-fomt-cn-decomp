"""Stage-8 acceptance check: opcode/call-id separation and readability rules.

usage: python check_stage8.py <map_editor_cli.exe> <rom>
"""
import re
import subprocess
import sys

try:
    sys.stdout.reconfigure(errors='replace')
except Exception:
    pass

FAILURES = []


def run(cli, *args):
    result = subprocess.run([cli] + list(args), capture_output=True, text=True, encoding='utf-8',
                            errors='replace')
    return result.stdout + result.stderr


def check(label, ok, detail=''):
    if ok:
        print('ok   %s' % label)
    else:
        FAILURES.append(label)
        print('FAIL %s   %s' % (label, detail))


def main():
    cli, rom = sys.argv[1], sys.argv[2]

    # 0.1 / 7: #365 must show exactly four rows, no phantom dialog start
    out = run(cli, '--commands', rom, '365')
    rows = [line.strip() for line in out.splitlines()[1:] if line.strip()]
    check('365 has 4 rows', len(rows) == 4, '%d rows' % len(rows))
    check('365 has one dialog start', out.count('准备对话框') == 1, out)
    check('365 dialog end is the call', '显示对话框' in out, out)
    check('365 ends with the opcode', rows and rows[-1] == '结束', out)

    # 2.1: dialog verbs are named after their action
    out = run(cli, '--commands', rom, '469')
    for needle in ('准备对话框', '显示对话框', '设置说话者', '设置立绘', '关闭说话者', '关闭立绘'):
        check('469 shows %s' % needle, needle in out, out[:600])

    # 5.5: 0x80 (标记已对话) is an action, it must stay visible
    check('469 keeps 标记已对话', '标记' in out and '已对话' in out, out[:600])

    # 5.1 / 5.4: the 303 state guard collapses into a single row
    check('469 guard collapsed', '[守卫]' in out and '303 项' in out, out[:400])
    check('469 no 读取状态 spam', out.count('读取状态') < 5, '%d rows' % out.count('读取状态'))

    # 5.2: comparison direction (#469 money check)
    check('469 money check direction', '持有金钱() < 5000' in out, out)

    # 5.3: choice shows the prompt, both options and their targets
    check('469 choice prompt', '提示：竹筐要５０００Ｇ哦、' in out, out)
    check('469 choice targets', '偏移 7979' in out and '偏移 8053' in out, out)
    check('469 choice branches', '├─ 1 买' in out and '└─ 2 不买了' in out, out)

    # 6: the reference rendering order
    order = ['标记', '准备对话框', '设置立绘 67', '设置说话者', '如果 (已有竹筐() != 0)',
             '显示文本 [0]', '如果 (持有金钱() < 5000)', '选择肢']
    positions = [out.find(needle) for needle in order]
    check('469 follows the reference order', all(p >= 0 for p in positions) and
          positions == sorted(positions), '%s' % positions)

    print()
    print('%d failures' % len(FAILURES))
    return 1 if FAILURES else 0


if __name__ == '__main__':
    sys.exit(main())
