"""Ratio of .byte/.4byte vs instructions in the .s between two labels."""
import io, re, sys

S = 'D:/Gba/recon/fomt_cn/cn_src/code_entities_cn.s'
lines = io.open(S, encoding='utf-8', errors='replace').read().split('\n')
a, b = sys.argv[1], sys.argv[2]
i = next(k for k, l in enumerate(lines) if l.startswith(a + ':'))
j = next(k for k, l in enumerate(lines) if k > i and l.startswith(b + ':'))
seg = lines[i:j]
data = sum(1 for l in seg if re.match(r'^\s*\.(byte|4byte|short|word|2byte)\b', l))
code = sum(1 for l in seg if re.match(r'^\s+[a-z]', l) and not l.strip().startswith('.'))
labels = sum(1 for l in seg if re.match(r'^\.?L?[\w.$]+:', l))
pool = sum(1 for l in seg if '@ =' in l or 'jump table' in l)
print('%s..%s: %d lines, data %d, code %d, labels %d, poollabels %d' % (a, b, len(seg), data, code, labels, pool))
