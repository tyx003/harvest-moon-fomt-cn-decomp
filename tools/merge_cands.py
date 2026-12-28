# scratch: merge verified candidates from a subagent dir into code_entities.cc
#
#   python merge_cands.py analysis/out/try/a1 [--apply]
#
# Each candidate is a standalone .cc that starts with #include "prelude.h" and
# defines exactly one func_XXXXXXXX. We strip the includes and splice the rest
# over the matching asm() block.
import re
import sys
from pathlib import Path

ROOT = Path(r'D:\Gba')
SRC = ROOT / 'src' / 'code_entities.cc'
FN = re.compile(r'^EC\s+[^;]*?\b(func_[0-9A-Fa-f]{8})\s*\(', re.M)


def strip_includes(text):
    out = []
    for line in text.splitlines():
        if re.match(r'^\s*#include\b', line):
            continue
        out.append(line)
    # drop leading blank lines
    while out and not out[0].strip():
        out.pop(0)
    return '\n'.join(out).rstrip() + '\n'


def find_block(lines, name):
    idx = None
    for i, l in enumerate(lines):
        if re.search(r'\.globl\s+%s\b' % re.escape(name), l):
            idx = i
            break
    if idx is None:
        return None, 'not found'
    start = None
    for i in range(idx, -1, -1):
        if re.match(r'^\s*asm\(', lines[i]):
            start = i
            break
    if start is None:
        return None, 'no enclosing asm('
    end = None
    for i in range(start, len(lines)):
        if re.search(r'\);\s*$', lines[i]):
            end = i
            break
    if end is None:
        return None, 'no closing );'
    block = ''.join(lines[start:end + 1])
    globls = re.findall(r'\.globl\s+(\w+)', block)
    if globls != [name]:
        return None, 'block defines %s' % globls
    return (start, end), None


def main(paths, apply):
    cands = []
    for d in paths:
        for p in sorted(Path(d).glob('*.cc')):
            t = p.read_text(encoding='utf-8', errors='replace')
            # prefer the name in the filename (f_0802B680.cc -> func_0802B680);
            # otherwise a leading prototype like `EC u32 func_XXXX(u32);` would
            # be mistaken for the target function.
            stem = re.match(r'^[a-z]_([0-9A-Fa-f]{8})$', p.stem)
            if stem:
                name = 'func_' + stem.group(1).upper().rjust(8, '0')
                if not re.search(r'\b%s\s*\(' % name, t):
                    print('  skip (name not in body):', p.name)
                    continue
            else:
                m = FN.search(t)
                if not m:
                    print('  skip (no EC func_*):', p.name)
                    continue
                name = m.group(1)
            cands.append((name, p, strip_includes(t)))
    print('candidates found:', len(cands))

    lines = SRC.read_text(encoding='utf-8').splitlines(keepends=True)
    done = skipped = 0
    for name, p, body in cands:
        span, err = find_block(lines, name)
        if err:
            print('  SKIP %-16s %s (%s)' % (name, err, p.name))
            skipped += 1
            continue
        s, e = span
        print('  OK   %-16s lines %d..%d -> %d lines of C++' % (name, s + 1, e + 1,
                                                               body.count('\n')))
        lines = lines[:s] + [body] + lines[e + 1:]
        done += 1
    print('merged: %d   skipped: %d' % (done, skipped))
    if apply and done:
        SRC.write_text(''.join(lines), encoding='utf-8')
        print('written to', SRC)
    elif done:
        print('(dry run -- pass --apply to write)')


if __name__ == '__main__':
    args = [a for a in sys.argv[1:] if not a.startswith('--')]
    main(args, '--apply' in sys.argv)
