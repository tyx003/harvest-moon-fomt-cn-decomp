"""Build a draft that keeps the frozen tail of an asm block after a C++ body.

Usage: python analysis/mkdraft.py <symbol> <cpp-body.cc> <tail-label> <out.cc>

The tail is everything from <tail-label> (inclusive) to the end of the asm block;
it is re-emitted as its own .byte asm block after the C++ body.
"""
import io
import re
import sys

ROOT = 'D:/Gba'
BASE = ROOT + '/analysis/tmp_mig2/ce_base.cc'

name, body_path, tail_label, out_path = sys.argv[1:5]
src = io.open(BASE, encoding='utf-8', newline='').read()

k = src.find('.globl ' + name + '\\n')
assert k > 0, 'symbol not found'
start = src.rfind('asm("', 0, k)
end = src.find(');', k) + 2
blk = src[start:end]

text = ''.join(re.findall(r'"((?:[^"\\]|\\.)*)"', blk))
text = text.replace('\\n', '\n').replace('\\"', '"').replace('\\\\', '\\')

i = text.find(tail_label + ':')
assert i > 0, 'tail label not found'
lines = [l for l in text[i:].split('\n')
         if l and l not in ('.syntax divided', '.syntax unified', '.align 2, 0')]
assert lines, 'empty tail'
assert not any('.4byte' in l or 'bl ' in l for l in lines), 'tail has relocations: ' + str(lines[:4])

body = io.open(body_path, encoding='utf-8', newline='').read().rstrip('\n')
out = [body, '', '// 块尾冻结字节（' + tail_label + ' 起）', 'asm(".syntax unified\\n"',
       '    ".align 2, 0\\n"']
out += ['    "' + l.replace('\\', '\\\\').replace('"', '\\"') + '\\n"' for l in lines]
out += ['    ".syntax divided\\n");', '']
io.open(out_path, 'w', encoding='utf-8', newline='').write('\n'.join(out))
print('tail lines:', len(lines), '->', out_path)
