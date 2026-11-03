"""mel_render.py -- 严格复刻 mel_tick 的配置，渲染整首歌。

mel_tick（用户确认"能听出旋律"的那一版）的配置：
  - 音符：三字节 key, velocity, duration（duration >= 0x80）
  - 音色：voice 0 的采样，从 0x0813C3D0 原样开始（不跳过 16 字节头）
  - 基准音：84
  - tick：1.0~1.5 ms（取 1.2）

本脚本把这套配置应用到一首歌的所有轨道，并让每条轨道独立循环。

用法:
  python mel_render.py <rom> <song-index> <out.wav> [seconds] [tick_ms] [base_key]
"""

import struct
import sys
import wave

ROM_BASE = 0x08000000
RATE = 13379
SAMPLE_POINTER = 0x0813C3D0
VOICEGROUP = 0x0813AEA4


def find_songs(data):
    songs = []
    tables = {0x0813AEA4, 0x0813B4A4}
    for off in range(0x200000, 0x300000, 2):
        if off + 8 > len(data):
            break
        count = struct.unpack_from('<H', data, off)[0]
        if not 1 <= count <= 16:
            continue
        if struct.unpack_from('<I', data, off + 4)[0] not in tables:
            continue
        tracks = [struct.unpack_from('<I', data, off + 8 + i * 4)[0] for i in range(count)]
        if not all(ROM_BASE <= t < ROM_BASE + len(data) for t in tracks):
            continue
        songs.append({'address': ROM_BASE + off, 'tracks': tracks})
    return songs


def scan_notes(data, start, end):
    notes = []
    position = start
    while position + 2 < end:
        key, velocity, duration = data[position], data[position + 1], data[position + 2]
        if key < 0x80 and velocity < 0x80 and duration >= 0x80:
            # a repeated key is a tie: extend the previous note instead of
            # retriggering the attack (that is what makes held notes sound held)
            if notes and notes[-1][0] == key and velocity <= notes[-1][1]:
                prev_key, prev_vel, prev_dur = notes[-1]
                notes[-1] = (prev_key, prev_vel, prev_dur + duration)
            else:
                notes.append((key, velocity, duration))
            position += 3
        else:
            position += 1
    return notes


def main():
    if len(sys.argv) < 4:
        print(__doc__)
        return 1
    rom_path, index_text, out_path = sys.argv[1:4]
    seconds = float(sys.argv[4]) if len(sys.argv) > 4 else 30.0
    tick_ms = float(sys.argv[5]) if len(sys.argv) > 5 else 1.2
    base_key = int(sys.argv[6]) if len(sys.argv) > 6 else 84

    data = open(rom_path, 'rb').read()
    songs = find_songs(data)
    song = songs[int(index_text)]
    pcm = data[SAMPLE_POINTER - ROM_BASE:SAMPLE_POINTER - ROM_BASE + 0x4000]

    starts = sorted(song['tracks'])
    track_notes = []
    for i, track in enumerate(song['tracks']):
        nxt = starts[starts.index(track) + 1] if starts.index(track) + 1 < len(starts) else track + 0x800
        notes = scan_notes(data, track - ROM_BASE, nxt - ROM_BASE)
        track_notes.append(notes)
        print('track %d @0x%08X: %d notes' % (i, track, len(notes)))

    tick = tick_ms / 1000.0
    frames = int(seconds * RATE)
    buffer = [0.0] * frames
    for notes in track_notes:
        if not notes:
            continue
        loop_ticks = sum(n[2] for n in notes)
        if loop_ticks <= 0:
            continue
        repeat = 0
        while repeat * loop_ticks * tick < seconds:
            cursor = repeat * loop_ticks
            for key, velocity, duration in notes:
                start = int(cursor * tick * RATE)
                length = int(duration * tick * RATE)
                if start >= frames:
                    break
                ratio = 2.0 ** ((key - base_key) / 12.0)
                gain = min(1.0, velocity / 100.0) * 0.18
                position = 0.0
                end_index = min(start + length, frames)
                for i in range(start, end_index):
                    if position >= len(pcm) - 1:
                        break
                    left = pcm[int(position)] - 128
                    right = pcm[int(position) + 1] - 128
                    frac = position - int(position)
                    buffer[i] += (left + (right - left) * frac) / 128.0 * gain
                    position += ratio
                cursor += duration
            repeat += 1

    peak = max(1e-9, max(abs(v) for v in buffer))
    scale = 0.85 / peak
    out = bytearray()
    for value in buffer:
        out += struct.pack('<h', int(max(-1.0, min(1.0, value * scale)) * 32767))
    with wave.open(out_path, 'wb') as handle:
        handle.setnchannels(1)
        handle.setsampwidth(2)
        handle.setframerate(RATE)
        handle.writeframes(bytes(out))
    print('wrote %s (%.1f s)' % (out_path, seconds))
    return 0


if __name__ == '__main__':
    sys.exit(main())
