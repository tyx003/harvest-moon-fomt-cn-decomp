"""Lists the unnamed control codes with a few sample contexts (dev tool).

usage: python ctrlscan.py <readable-all.txt>
"""
import re
import sys
from collections import defaultdict

try:
    sys.stdout.reconfigure(errors='replace')
except Exception:
    pass

path = sys.argv[1]
out_path = sys.argv[2] if len(sys.argv) > 2 else None
current = '?'
samples = defaultdict(list)
counts = defaultdict(int)

for line in open(path, encoding='utf-8', errors='replace'):
    if line.startswith('#'):
        current = line.split()[0]
        continue
    for match in re.finditer(r'\[ctrl ([0-9A-F]{2})\]', line):
        code = match.group(1)
        counts[code] += 1
        text = line.strip()
        if len(samples[code]) < 6 and text not in samples[code]:
            samples[code].append('%s  %s' % (current, text))

report = []
for code in sorted(counts):
    report.append('=== ctrl %s  (%d occurrences) ===' % (code, counts[code]))
    for sample in samples[code]:
        report.append('   ' + sample)
    report.append('')
text = chr(10).join(report)
if out_path:
    with open(out_path, 'w', encoding='utf-8') as handle:
        handle.write(text)
else:
    print(text)
