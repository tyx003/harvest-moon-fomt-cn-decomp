# scratch: replace one asm block in code_entities.cc with a C++ definition
#
#   python apply_fn.py <funcname> <file-with-the-cpp-body.cc>
#
# Refuses to act unless the enclosing asm() block defines exactly that one
# function -- so a mis-targeted edit cannot silently delete neighbours.
import re
import sys
from pathlib import Path

SRC = Path(r'D:\Gba\src\code_entities.cc')


def main(name, body_path):
    lines = SRC.read_text(encoding='utf-8').splitlines(keepends=True)
    body = Path(body_path).read_text(encoding='utf-8')

    idx = None
    for i, l in enumerate(lines):
        if re.search(r'\.globl\s+%s\b' % re.escape(name), l):
            idx = i
            break
    if idx is None:
        print('not found: %s' % name); return 1

    start = None
    for i in range(idx, -1, -1):
        if re.match(r'^\s*asm\(', lines[i]):
            start = i
            break
    if start is None:
        print('enclosing asm( not found'); return 1

    end = None
    for i in range(start, len(lines)):
        if re.search(r'\);\s*$', lines[i]):
            end = i
            break
    if end is None:
        print('closing ); not found'); return 1

    block = ''.join(lines[start:end + 1])
    globls = re.findall(r'\.globl\s+(\w+)', block)
    if len(globls) != 1 or globls[0] != name:
        print('block defines %s, refusing (need exactly %s)' % (globls, name)); return 1

    # labels defined in the block that might be referenced elsewhere
    labels = re.findall(r'^\s*"(\.L[0-9A-Fa-f]+):\\n"\s*$', block, re.M)
    text_all = ''.join(lines)
    dangling = []
    for lab in labels:
        uses = len(re.findall(r'\b%s\b' % re.escape(lab), text_all))
        # one definition + any branch uses
        if uses > 1 + block.count(lab + ':'):
            dangling.append(lab)
    if dangling:
        print('labels referenced outside the block: %s -- abort' % dangling); return 1

    new = lines[:start] + [body if body.endswith('\n') else body + '\n'] + lines[end + 1:]
    SRC.write_text(''.join(new), encoding='utf-8')
    print('replaced %s (lines %d..%d, %d lines) with %d lines of C++'
          % (name, start + 1, end + 1, end - start + 1, body.count('\n')))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv[1], sys.argv[2]))
