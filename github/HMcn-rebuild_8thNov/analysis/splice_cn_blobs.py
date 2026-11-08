import sys, re

# 混编：把 C++ 编译产物中指定的函数体替换成 CN ROM 的原始字节
# 用法: splice_cn_blobs.py <profile> <in.s> <out.s> <blobs.bin>

PROFILES = {
    'field': [
        ('DayUpdate__9FieldPlotiRC8GameDate', 0x000, 0x34C),
        ('method_0800AB08__9FieldPlot6Season', 0x34C, 0x3FC),
        ('method_0800AF20__C9FieldPlot', 0x748, 0x3C),
        ('method_0800AF5C__C9FieldPlotPC9FieldPlotT1', 0x784, 0x180),
    ],
    'barn': [
        ('AttemptBirth__4BarnUi', 0x000, 0x154),
    ],
}

def main():
    profile, src_path, out_path, bin_path = sys.argv[1:5]
    targets = PROFILES[profile]
    data = open(bin_path, 'rb').read()
    lines = open(src_path, encoding='utf-8', errors='replace').read().split(chr(10))

    blobs = {}
    for name, off, n in targets:
        chunk = data[off:off+n]
        assert len(chunk) == n, (name, len(chunk), n)
        body = []
        for i in range(0, n, 16):
            piece = chunk[i:i+16]
            body.append(chr(9)+'.byte'+chr(9)+','.join('0x%02X' % b for b in piece))
        blobs[name] = body

    out, i, hits = [], 0, 0
    while i < len(lines):
        line = lines[i]
        done = False
        for name, off, n in targets:
            if line.strip() == name + ':':
                j = i + 1
                while j < len(lines) and re.match(r'^\.(LFB|LM|LBB|LBE)[0-9]*:', lines[j].strip()):
                    j += 1
                k = j
                while k < len(lines) and not lines[k].strip().startswith('.LFE'):
                    k += 1
                out.extend(lines[i:j])
                out.extend(blobs[name])
                out.append(chr(9)+'.align'+chr(9)+'2, 0')
                i = k
                hits += 1
                done = True
                break
        if done:
            continue
        out.append(line)
        i += 1

    assert hits == len(targets), ('spliced %d of %d' % (hits, len(targets)))
    open(out_path, 'w', encoding='utf-8').write(chr(10).join(out))
    print('spliced %d functions (%s) -> %s' % (hits, profile, out_path))

main()