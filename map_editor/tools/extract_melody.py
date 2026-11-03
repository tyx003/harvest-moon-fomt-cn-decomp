"""extract_melody.py -- 从一条轨道里"只挑干净的三字节音符"导出旋律。

背景：这条轨道的音符几乎都是 `key, velocity, 0x88` 三字节组（0x88 是固定的第三字节）。
中间夹着命令区（音色/音量/跳转），按操作码表解析容易错位。

这个脚本用最保守的方式：扫描整个区间，凡是 `b0 < 0x80 and b1 < 0x80 and b2 == 0x88`
就当成一个音符，按出现顺序串成旋律。命令区自然被跳过。

用法:
  python extract_melody.py <rom> <start> <end> <out.wav> [note_ms] [base_key] [voice]
"""

import struct
import sys
import wave

ROM_BASE = 0x08000000
RATE = 13379
SAMPLE_TABLE = 0x0813AEA4


def load_samples(data):
    """Gap-tolerant sample table reader."""
    samples = []
    base = SAMPLE_TABLE - ROM_BASE

    def plausible(index):
        if index + 12 > len(data):
            return None
        length, pointer = struct.unpack_from('<II', data, index)
        if not (16 <= length <= 0x20000):
            return None
        if not (ROM_BASE <= pointer < ROM_BASE + len(data)):
            return None
        return length, pointer

    position = base
    limit = base + 0x800
    while position + 12 <= limit and len(samples) < 256:
        if plausible(position) and plausible(position + 12):
            while True:
                record = plausible(position)
                if not record:
                    break
                samples.append((record[0], record[1] - ROM_BASE))
                position += 12
            continue
        position += 4
    return samples


def main():
    if len(sys.argv) < 5:
        print(__doc__)
        return 1
    rom_path, start_text, end_text, out_path = sys.argv[1:5]
    note_ms = float(sys.argv[5]) if len(sys.argv) > 5 else 160.0
    base_key = int(sys.argv[6]) if len(sys.argv) > 6 else 84
    voice = int(sys.argv[7]) if len(sys.argv) > 7 else 40

    data = open(rom_path, 'rb').read()
    samples = load_samples(data)
    if not samples or voice >= len(samples):
        print('bad sample table')
        return 1

    start = int(start_text, 0) - ROM_BASE
    end = int(end_text, 0) - ROM_BASE
    notes = []
    for i in range(start, end - 2):
        b0, b1, b2 = data[i], data[i + 1], data[i + 2]
        if b0 < 0x80 and b1 < 0x80 and b2 == 0x88:
            if not notes or notes[-1][0] != b0:
                notes.append((b0, b1))
    print('melody notes:', len(notes))
    if not notes:
        return 1

    frames = int(len(notes) * note_ms / 1000.0 * RATE) + RATE
    buffer = [0.0] * frames
    sample_length, sample_data = samples[voice]
    pcm = data[sample_data:sample_data + min(sample_length, 0x2000)]
    cursor = 0
    length = int(note_ms / 1000.0 * RATE)
    for key, velocity in notes:
        ratio = 2.0 ** ((key - base_key) / 12.0)
        position = 0.0
        end_index = min(cursor + length, frames)
        for i in range(cursor, end_index):
            if position >= len(pcm) - 1:
                break
            left = pcm[int(position)] - 128
            right = pcm[int(position) + 1] - 128
            frac = position - int(position)
            buffer[i] += (left + (right - left) * frac) / 128.0 * 0.4
            position += ratio
        cursor += length
        if cursor >= frames:
            break

    peak = max(1e-9, max(abs(v) for v in buffer))
    scale = 0.8 / peak
    out = bytearray()
    for value in buffer:
        out += struct.pack('<h', int(max(-1.0, min(1.0, value * scale)) * 32767))
    with wave.open(out_path, 'wb') as handle:
        handle.setnchannels(1)
        handle.setsampwidth(2)
        handle.setframerate(RATE)
        handle.writeframes(bytes(out))
    print('wrote %s (%.1f s)' % (out_path, len(out) / 2 / RATE))
    return 0


if __name__ == '__main__':
    sys.exit(main())
