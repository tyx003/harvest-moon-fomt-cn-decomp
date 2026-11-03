"""export_samples.py -- 把指定的采样导出成 WAV（按它自己声明的采样率）。

用法:
  python export_samples.py <rom> <outdir> <addr> [addr ...]

每个采样前面有 16 字节头：
  u16 type, u16 status, u32 freq, u32 loopStart, u32 size
实际采样率 ≈ freq / 1024。
"""

import os
import struct
import sys
import wave

ROM_BASE = 0x08000000


def export(data, address, out_path):
    offset = address - ROM_BASE
    kind, status, freq, loop_start, size = struct.unpack_from('<HHIII', data, offset)
    pcm = data[offset + 16:offset + 16 + size]
    if not pcm:
        print('  0x%08X: empty' % address)
        return
    rate = int(round(freq / 1024.0)) if freq else 13379
    rate = max(4000, min(44100, rate))
    out = bytearray()
    for byte in pcm:
        out += struct.pack('<h', (byte - 128) * 256)
    with wave.open(out_path, 'wb') as handle:
        handle.setnchannels(1)
        handle.setsampwidth(2)
        handle.setframerate(rate)
        handle.writeframes(bytes(out))
    print('  0x%08X -> %s  type %d status 0x%04X rate %d Hz size %d loop %d'
          % (address, out_path, kind, status, rate, size, loop_start))


def main():
    if len(sys.argv) < 4:
        print(__doc__)
        return 1
    rom_path, outdir = sys.argv[1], sys.argv[2]
    data = open(rom_path, 'rb').read()
    os.makedirs(outdir, exist_ok=True)
    for text in sys.argv[3:]:
        address = int(text, 0)
        name = 'sample_%08X.wav' % address
        export(data, address, os.path.join(outdir, name))
    return 0


if __name__ == '__main__':
    sys.exit(main())
