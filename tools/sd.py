"""compact seqdiff: sd.py <addr-hex> <cand.cc> [len-hex] [--full]

Prints differing instruction groups compactly, then a total.
"""
import importlib.util
import sys
import difflib
from pathlib import Path

TOOLS = Path(__file__).parent
spec = importlib.util.spec_from_file_location('seqdiff', TOOLS / 'seqdiff.py')
sd = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sd)


def main():
    addr = int(sys.argv[1], 16)
    cand = Path(sys.argv[2])
    length = int(sys.argv[3], 16) if len(sys.argv) > 3 and not sys.argv[3].startswith('-') else None
    full = '--full' in sys.argv

    obj = sd.build(cand)
    if obj is None:
        return 1
    rom = (sd.RECON / 'rom' / 'HMCN_original.gba').read_bytes()
    if length is None:
        nm = sd.run([sd.NM, '-n', str(sd.RECON / 'hmcn.elf')]).stdout
        syms = []
        for ln in nm.splitlines():
            q = ln.split()
            if len(q) == 3 and q[1] in 'Tt':
                try:
                    syms.append((int(q[0], 16), q[2]))
                except ValueError:
                    pass
        syms.sort()
        nxt = next((a for a, _ in syms if a > addr), addr + 4)
        length = nxt - addr
    want = rom[addr - sd.BASE: addr - sd.BASE + length]
    b = sd.run([sd.OBJCOPY, '-O', 'binary', '--only-section=.text', str(obj), str(sd.OUT / 'cand.bin')])
    if b.returncode:
        print('objcopy failed:\n' + b.stderr[:1500]); return 1
    blob = (sd.OUT / 'cand.bin').read_bytes()
    names = sd.run([sd.NM, '-n', str(obj)]).stdout
    off = 0
    for ln in names.splitlines():
        q = ln.split()
        if len(q) == 3 and q[1] in 'Tt' and q[2].lower() == 'func_%08x' % addr:
            off = int(q[0], 16)
    got = blob[off:off + length]

    (sd.OUT / 'want.bin').write_bytes(want)
    (sd.OUT / 'got.bin').write_bytes(got)
    wl = sd.dump(sd.OUT / 'want.bin', addr)
    gl = sd.dump(sd.OUT / 'got.bin', addr)
    (TOOLS.parent / 'want.dis.txt').write_text(
        '\n'.join('%08X  %s' % (a, t) for a, _, t in wl), encoding='utf-8')
    (TOOLS.parent / 'got.dis.txt').write_text(
        '\n'.join('%08X  %s' % (a, t) for a, _, t in gl), encoding='utf-8')

    w = [t for _, _, t in wl]
    g = [t for _, _, t in gl]
    print('ROM %d instr, CAND %d instr  (want %d bytes, got %d bytes)' % (len(w), len(g), len(want), len(got)))
    sm = difflib.SequenceMatcher(None, w, g, autojunk=False)
    nd = 0
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == 'equal':
            continue
        nd += max(i2 - i1, j2 - j1)
        print('--- %s ROM[%d:%d] CAND[%d:%d]' % (tag, i1, i2, j1, j2))
        for k in range(i1, i2):
            print('  W %-30s @%08X' % (w[k], wl[k][0]))
        for k in range(j1, j2):
            print('  G %-30s @%08X' % (g[k], gl[k][0]))
    print('TOTAL %d differing instructions (ratio %.3f)' % (nd, sm.ratio()))
    if full:
        print('\n===== WANT =====')
        for k, (a, _, t) in enumerate(wl):
            print('%3d %08X  %s' % (k, a, t))
        print('\n===== GOT =====')
        for k, (a, _, t) in enumerate(gl):
            print('%3d %08X  %s' % (k, a, t))
    return 0


if __name__ == '__main__':
    sys.exit(main())
