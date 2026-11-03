"""Stage-6 acceptance check: instruction table, switch/JUMP blocks, choice menus
and the event editor's in-place patching.

usage: python check_stage6.py <map_editor_cli.exe> <rom>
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


def main():
    cli, rom = sys.argv[1], sys.argv[2]
    temp = tempfile.mkdtemp(prefix='hm6_')

    # 7.3: #5 has a 17-entry JUMP table and two switches (arg 0 and arg 1)
    out = run(cli, '--switch', rom, '5')
    blocks = re.findall(r'block (\d+): (\d+) cases, targets (\w+)', out)
    check('script 5 has 2 switch blocks', len(blocks) == 2, out.strip())
    check('script 5 block targets valid', all(b[2] == 'valid' for b in blocks), out.strip())

    # 7.1: #750 has one switch block with two cases
    out = run(cli, '--switch', rom, '750')
    blocks = re.findall(r'block (\d+): (\d+) cases, targets (\w+)', out)
    check('script 750 has 1 switch block', len(blocks) == 1, out.strip())
    check('script 750 switch has 2 cases', blocks and blocks[0][1] == '2', out.strip())

    # 7.1 / 7.2: choice menus render their option texts
    out = run(cli, '--commands', rom, '750')
    check('script 750 choice (2 options)', '\u9009\u62e9\u80a2 (2 \u9879)' in out, out[:400])
    check('script 750 option text', '\u73a9' in out and '\u592a\u5fd9\u4e86\u3002\u4e0d\u884c\uff01' in out)

    out = run(cli, '--commands', rom, '811')
    check('script 811 choice (5 options)', '\u9009\u62e9\u80a2 (5 \u9879)' in out, out[:400])
    check('script 811 option text', '\uff33\uff35\uff27\uff24\uff37' in out)

    # event editor: the first command of #750 is an editable SET_MAP
    out = run(cli, '--commands', rom, '750')
    check('script 750 SET_MAP command', '143,114' in out, out[:300])

    # locate the first text command (indices shift as the renderer evolves)
    listing_lines = run(cli, '--commands', rom, '750').splitlines()[1:]
    text_index = next((i for i, line in enumerate(listing_lines) if '显示文本' in line), -1)
    check('text command exists', text_index >= 0, '%d' % text_index)

    # in-place patch: exactly one byte changes and the text follows
    source = os.path.join(temp, 'in.gba')
    target = os.path.join(temp, 'out.gba')
    shutil.copyfile(rom, source)
    out = run(cli, '--command-edit', source, '750', str(text_index), '0', '5', target)
    check('edit applies', 'after :' in out and '\u554a\u3002\u54e5\u54e5\uff01' in out, out.strip())
    before = open(rom, 'rb').read()
    after = open(target, 'rb').read()
    check('rom size unchanged', len(before) == len(after), '%d vs %d' % (len(before), len(after)))
    changed = sum(1 for a, b in zip(before, after) if a != b)
    check('exactly one byte patched', changed == 1, '%d bytes differ' % changed)

    out = run(cli, '--commands', target, '750')
    check('patched rom shows the new text', '\u554a\u3002\u54e5\u54e5\uff01' in out, out[:300])

    # ---- stage 6A ----
    # 1.1: the choice block expands into per-option bodies (4 branches for #811)
    out = run(cli, '--readable', rom, '811')
    markers = [line for line in out.splitlines() if '├─' in line or '└─' in line]
    check('811 choice expands branches', len(markers) == 4, '%d branches' % len(markers))

    # 1.2: #318 branches at 118 / 153 / 188
    out = run(cli, '--readable', rom, '318')
    check('318 branch targets', 'L76' in out and 'L99' in out and 'LBC' in out, out[:800])

    # 2.x: text content editing keeps the STR length and only touches one string
    text_source = os.path.join(temp, 'text_in.gba')
    text_target = os.path.join(temp, 'text_out.gba')
    shutil.copyfile(rom, text_source)
    utf8_path = os.path.join(temp, 'new_text.txt')
    open(utf8_path, 'wb').write('哈哈'.encode('utf-8'))
    out = run(cli, '--text-edit', text_source, '750', '1', '@' + utf8_path, text_target)
    check('text edit applies', 'after : 哈哈' in out, out.strip())
    before = open(rom, 'rb').read()
    after = open(text_target, 'rb').read()
    check('text edit keeps rom size', len(before) == len(after))
    before_cmds = run(cli, '--commands', rom, '750').splitlines()
    after_cmds = run(cli, '--commands', text_target, '750').splitlines()
    changed_lines = [i for i, (a, b) in enumerate(zip(before_cmds, after_cmds)) if a != b]
    check('only one command line changed', len(before_cmds) == len(after_cmds) and len(changed_lines) == 1,
          '%d lines differ' % len(changed_lines))

    shutil.rmtree(temp, ignore_errors=True)
    print()
    print('%d failures' % len(FAILURES))
    return 1 if FAILURES else 0


if __name__ == '__main__':
    sys.exit(main())
