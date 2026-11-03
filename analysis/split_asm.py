"""Split multi-function asm("...") blocks in src/code_entities.cc into one block per function.

Alignment follows the reference .s: thumb_func_start implies .align 2, 0; the four
non_word_aligned_thumb_func_start entries must not get one.

Usage: python analysis/split_asm.py [--check] [path]
"""
import io
import re
import sys

ROOT = 'D:/Gba'
CC = ROOT + '/src/code_entities.cc'
REF = ROOT + '/recon/fomt_cn/cn_src/code_entities_cn.s'
NONALIGNED = set(re.findall(r'non_word_aligned_thumb_func_start\s+(\w+)',
                            io.open(REF, encoding='utf-8').read()))


def unescape(s):
    return s.replace('\\"', '"').replace('\\n', '\n').replace('\\\\', '\\')


def escape(s):
    return s.replace('\\', '\\\\').replace('"', '\\"').replace('\n', '\\n')


def literals(stmt):
    return unescape(''.join(re.findall(r'"((?:[^"\\]|\\.)*)"', stmt)))


def render(text):
    lines = text.split('\n')
    if lines and lines[-1] == '':
        lines.pop()
    out = []
    for n, line in enumerate(lines):
        if n == 0:
            head = 'asm("' + escape(line) + '\\n"'
        else:
            head = '    "' + escape(line) + '\\n"'
        if n == len(lines) - 1:
            head += ');'
        out.append(head)
    return out


def split_block(stmt):
    body = literals(stmt)
    if not body.startswith('.syntax unified\n'):
        return None
    names = re.findall(r'(?m)^\.globl (\w+)$', body)
    if len(names) < 2:
        return None
    chunks = re.split(r'(?m)^(\.globl \w+)$\n', body)
    pre = chunks[0]
    entries = [(chunks[i], chunks[i + 1]) for i in range(1, len(chunks), 2)]
    last_name, last_txt = entries[-1]
    if last_txt.endswith('.syntax divided\n'):
        entries[-1] = (last_name, last_txt[:-len('.syntax divided\n')])
    else:
        raise AssertionError('block does not end with .syntax divided: ' + last_name)

    parts = []
    for n, (globl, txt) in enumerate(entries):
        name = globl.split()[1]
        if n == 0:
            head = pre
            if name not in NONALIGNED and '.align' not in head:
                head += '.align 2, 0\n'
            txt = head + globl + '\n' + txt
        else:
            head = '.syntax unified\n'
            if name not in NONALIGNED:
                head += '.align 2, 0\n'
            txt = head + globl + '\n' + txt
        if not txt.startswith('.syntax unified\n'):
            txt = '.syntax unified\n' + txt
        parts.append(txt + '.syntax divided\n')
    return parts


def main():
    argv = [a for a in sys.argv[1:] if not a.startswith('--')]
    path = argv[0] if argv else CC
    src = io.open(path, encoding='utf-8', newline='').read()
    out = []
    i = 0
    changed = 0
    while True:
        k = src.find('asm("', i)
        if k < 0:
            out.append(src[i:])
            break
        out.append(src[i:k])
        j = k
        depth = 0
        in_str = False
        while j < len(src):
            c = src[j]
            if in_str:
                if c == '\\':
                    j += 2
                    continue
                if c == '"':
                    in_str = False
                j += 1
                continue
            if c == '"':
                in_str = True
            elif c == '(':
                depth += 1
            elif c == ')':
                depth -= 1
                if depth == 0:
                    j += 1
                    if j < len(src) and src[j] == ';':
                        j += 1
                    break
            j += 1
        stmt = src[k:j]
        parts = split_block(stmt)
        if parts is None:
            out.append(stmt)
        else:
            changed += 1
            out.append('\n'.join(l for p in parts for l in render(p)) + '\n')
        i = j
    if '--check' in sys.argv:
        print('would split %d blocks' % changed)
        return
    io.open(path, 'w', encoding='utf-8', newline='').write(''.join(out))
    print('split %d blocks, wrote %s' % (changed, path))


main()
