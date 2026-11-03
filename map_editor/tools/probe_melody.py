"""probe_melody.py -- 只渲染某一条轨道的"干净音符段"，用来校准速度和音高。

用法:
  python probe_melody.py <rom> <start-address> <end-address> <out.wav> <tick_ms> [base_key] [voice]

它会从 start 到 end 按 "key, vel, dur" 三字节解析，每 3 字节一个音符，
用固定的 tick 毫秒数渲染成一条单声部旋律，方便判断节奏/音高对不对。
"""

import struct
import sys
import wave

ROM_BASE = 0x08000000
RATE = 13379
SAMPLE_TABLE = 0x0813AEA4


def load_samples(data):
    samples = []
    address = SAMPLE_TABLE - ROM_BASE
    for _ in range(256):
        if address + 12 > len(data):
            break
        length, pointer = struct.unpack_from('<II', data, address)
        if not (16 <= length <= 0x20000):
            break
        if not (ROM_BASE <= pointer < ROM_BASE + len(data)):
            break
        samples.append((length, pointer - ROM_BASE))
        address += 12
    return samples


def decode_notes(data, start, end):
    notes = []
    position = start
    while position + 2 < end:
        key, velocity, duration = data[position], data[position + 1], data[position + 2]
        if key >= 0x80 or velocity >= 0x80 or duration == 0:
            position += 1
            continue
        if notes and notes[-1][0] == key and velocity <= notes[-1][1]:
            notes[-1] = (key, notes[-1][1], notes[-1][2] + duration)
        else:
            notes.append((key, velocity, duration))
        position += 3
    return notes


def main():
    if len(sys.argv) < 6:
        print(__doc__)
        return 1
    rom_path, start_text, end_text, out_path = sys.argv[1:5]
    tick_ms = float(sys.argv[5])
    base_key = int(sys.argv[6]) if len(sys.argv) > 6 else 84
    voice = int(sys.argv[7]) if len(sys.argv) > 7 else 0

    data = open(rom_path, 'rb').read()
    samples = load_samples(data)
    if not samples:
        print('no samples')
        return 1
    start = int(start_text, 0) - ROM_BASE
    end = int(end_text, 0) - ROM_BASE
    notes = decode_notes(data, start, end)
    print('notes:', len(notes))

    tick = tick_ms / 1000.0
    total = sum(n[2] for n in notes) * tick
    frames = int(total * RATE) + RATE
    buffer = [0.0] * frames
    cursor = 0
    for key, velocity, duration in notes:
        length = int(duration * tick * RATE)
        index = voice % len(samples)
        sample_length, sample_data = samples[index]
        pcm = data[sample_data:sample_data + min(sample_length, 0x2000)]
        if not pcm:
            continue
        ratio = 2.0 ** ((key - base_key) / 12.0)
        position = 0.0
        gain = 0.35
        end_index = min(cursor + length, frames)
        for i in range(cursor, end_index):
            if position >= len(pcm) - 1:
                break
            left = pcm[int(position)] - 128
            right = pcm[int(position) + 1] - 128
            frac = position - int(position)
            buffer[i] += (left + (right - left) * frac) / 128.0 * gain
            position += ratio
        cursor += length
        if cursor >= frames:
            break

    peak = max(1e-9, max(abs(v) for v in buffer))
    scale = 0.8 / peak
    out = bytearray()
    for value in buffer:
        sample = int(max(-1.0, min(1.0, value * scale)) * 32767)
        out += struct.pack('<h', sample)
    with wave.open(out_path, 'wb') as handle:
        handle.setnchannels(1)
        handle.setsampwidth(2)
        handle.setframerate(RATE)
        handle.writeframes(bytes(out))
    print('wrote %s (%.1f s, tick %.1f ms)' % (out_path, len(out) / 2 / RATE, tick_ms))
    return 0


if __name__ == '__main__':
    sys.exit(main())
