"""Stage-7 acceptance check: A-tier edits, parameter ranges and the length guard.

usage: python check_stage7.py <map_editor_cli.exe> <rom>
"""
import os
import re
import shutil
import subprocess
import sys

try:
    sys.stdout.reconfigure(errors='replace')
except Exception:
    pass
import tempfile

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


def command_index(cli, rom, script, needle):
    out = run(cli, '--commands', rom, str(script)).splitlines()
    for i, line in enumerate(out[1:]):  # line 0 is the header
        if needle in line:
            return i
    return -1


def main():
    cli, rom = sys.argv[1], sys.argv[2]
    temp = tempfile.mkdtemp(prefix='hm7_')
    work = os.path.join(temp, 'work.gba')
    shutil.copyfile(rom, work)

    # 11: the command list uses readable names
    listing = run(cli, '--commands', rom, '750')
    check('dialog start marker', '准备对话框' in listing, listing[:400])
    check('dialog end marker', '显示对话框' in listing, listing[:400])
    check('speaker with name', '设置说话者' in listing and '(' in listing)
    check('queries folded into conditions', '如果 (' in listing, listing[:800])

    speaker = command_index(cli, work, 750, '设置说话者')
    portrait = command_index(cli, work, 750, '设置立绘')
    wait = command_index(cli, work, 750, '等待 ')
    text = command_index(cli, work, 750, '显示文本:')

    # 1: speaker 16 -> 15 is accepted
    out = run(cli, '--command-edit', work, '750', str(speaker), '0', '15', os.path.join(temp, 'a.gba'))
    check('speaker edit accepted', 'saved to' in out, out.strip())

    # 2: portrait 129 -> 200 is rejected (range 0-183)
    out = run(cli, '--command-edit', work, '750', str(portrait), '0', '200',
              os.path.join(temp, 'b.gba'))
    check('portrait 200 rejected', 'edit rejected' in out, out.strip())

    # 3: wait 60 -> 300 is rejected (push8 / 0-255)
    out = run(cli, '--command-edit', work, '750', str(wait), '0', '300',
              os.path.join(temp, 'c.gba'))
    check('wait 300 rejected', 'edit rejected' in out, out.strip())

    # 5: growing a text is rejected
    long_path = os.path.join(temp, 'long.txt')
    open(long_path, 'wb').write('\u8fd9\u662f\u5f88\u957f\u5f88\u957f\u7684\u4e00\u53e5\u8bdd'.encode('utf-8'))
    out = run(cli, '--text-edit', work, '750', '1', '@' + long_path, os.path.join(temp, 'd.gba'))
    check('longer text rejected', 'rejected' in out or '\u53d8\u957f' in out, out.strip())

    # 9: the size guard rejects a grown script
    out = run(cli, '--save-guard-test', rom, '750')
    check('clean size equals riff size', 'old=3810 new=3810' in out, out.strip())
    check('grown script rejected', 'ok=0' in out and '\u53d8\u957f' in out, out.strip())

    # the size model must hold for every script
    out = run(cli, '--size-check', rom)
    check('size model on all scripts', '0 mismatched' in out, out.strip())

    shutil.rmtree(temp, ignore_errors=True)
    print()
    print('%d failures' % len(FAILURES))
    return 1 if FAILURES else 0


if __name__ == '__main__':
    sys.exit(main())
