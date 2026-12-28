"""Verify the numbered source directories form an ordered ROM prefix."""
import csv
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]


def main():
    previous = -1
    number = count = 0
    group = gap = None
    with (ROOT / 'functions_semantic.csv').open(encoding='utf-8-sig', newline='') as stream:
        for row in csv.DictReader(stream):
            address = int(row['address'], 16)
            path = Path(row['source'])
            if address <= previous or not (ROOT / path).is_file():
                raise SystemExit(f'{address:#010x}: unordered address or missing file: {path}')
            previous = address
            match = re.fullmatch(r'src/([0-9]{3})[^/]+', path.parent.as_posix())
            if not match:
                if gap is None:
                    gap = address
                continue
            if gap is not None:
                raise SystemExit(f'{path}: skipped unclassified function at {gap:#010x}')
            if path.parent != group:
                if int(match[1]) <= number:
                    raise SystemExit(f'{address:#010x}: {path.parent} follows {group}')
                number = int(match[1])
                group = path.parent
                print(f'{address:#010x}  {group.name}')
            count += 1
    print(f'{count} classified functions; next address: {hex(gap) if gap else "end"}')


if __name__ == '__main__':
    main()
