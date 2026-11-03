"""Compares the legacy event dump with the reference, ignoring decoded text lines.

The stage-2 reference (analysis/events_all.txt) predates the glyph-table fixes, so
the `文本:` lines legitimately differ; every structural line must still match.

usage: python check_dump_structure.py <reference.txt> <generated.txt>
"""
import re
import sys

try:
    sys.stdout.reconfigure(errors='replace')
except Exception:
    pass


def structural(path):
    """Keeps instruction/section lines, drops decoded-text lines."""
    out = []
    for line in open(path, encoding='utf-8', errors='replace'):
        body = line.strip()
        if not body:
            out.append('')
            continue
        if body in ('[字节码]', '[文本]'):
            out.append(body)
            continue
        if body.startswith('#') and '0x' not in body:
            continue  # a decoded text that happens to start with '#'
        if re.match(r'^\d+\s\s', body) or body[0] in '#=':
            out.append(body)
            continue
        if body.startswith('call'):
            out.append(body)
    return out


def main():
    reference = structural(sys.argv[1])
    generated = structural(sys.argv[2])
    if reference == generated:
        print('structure identical (%d lines)' % len(reference))
        return 0
    shown = 0
    for index in range(min(len(reference), len(generated))):
        if reference[index] != generated[index]:
            shown += 1
            if shown <= 5:
                print('line %d:' % (index + 1))
                print('  ref: %r' % reference[index])
                print('  got: %r' % generated[index])
    print('structure differs: ref %d / got %d lines, %d mismatches'
          % (len(reference), len(generated), shown))
    return 1


if __name__ == '__main__':
    sys.exit(main())
