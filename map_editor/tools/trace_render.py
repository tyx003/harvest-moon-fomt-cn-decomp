"""trace_render.py -- 用 pos_trace 的实测数据渲染（含每个槽位的音色）。

输入记录: frame,slot,byte,delta
  - byte < 0x80 且 delta >= 3 -> 音符起始，从 ROM 读 velocity/duration
  - 其它 -> 命令，忽略

每个槽位用哪条轨道的音色（来自之前的 ROM 扫描）：
  slot 0 -> voice 47, 1 -> 31, 2 -> 19, 3 -> 3, 4 -> 23, 5 -> 40, 6 -> 44, 7 -> 58
（type 3 = 波形通道，type 0 = 采样，type 1/2 = 方波，type 8 = 噪声）

用法:
  python trace_render.py <rom> <trace.txt> <out.wav> [tick_ms] [key_offset]
"""

import struct
import sys
import wave

ROM_BASE = 0x08000000
RATE = 13379
FPS = 60.0
VOICEGROUP = 0x0813AEA4
SLOT_VOICE = {0: 47, 1: 31, 2: 19, 3: 3, 4: 23, 5: 40, 6: 44, 7: 58}


def load_voices(data, table, count=128):
    voices = []
    for i in range(count):
        packed, pointer = struct.unpack_from('<II', data, table - ROM_BASE + i * 12)
        voices.append({'type': packed & 0xFF, 'base': (packed >> 8) & 0xFF, 'sample': pointer})
    return voices


def wave_table(data, pointer):
    raw = data[pointer - ROM_BASE:pointer - ROM_BASE + 16]
    values = []
    for byte in raw:
        values.extend([byte & 0x0F, byte >> 4])
    return values or [8] * 32


def render_note(buffer, start, length, key, velocity, voice, data, key_offset):
    if length <= 0 or start >= len(buffer):
        return
    kind = voice['type']
    gain = min(1.0, velocity / 127.0) * 0.22
    attack = max(1, int(0.004 * RATE))
    release = max(1, int(0.05 * RATE))

    def env_at(i):
        if i < attack:
            return i / attack
        if length - i < release:
            return (length - i) / release
        return 1.0

    if kind == 3:
        table = wave_table(data, voice['sample'])
        steps = len(table)
        freq = 440.0 * (2.0 ** ((key + key_offset - 69) / 12.0))
        if freq <= 20 or freq > RATE / 2:
            return
        step = freq * steps / RATE
        phase = 0.0
        for i in range(length):
            frame = start + i
            if frame >= len(buffer):
                break
            buffer[frame] += (table[int(phase) % steps] / 7.5 - 1.0) * gain * env_at(i)
            phase += step
        return

    if kind in (1, 2):
        freq = 440.0 * (2.0 ** ((key + key_offset - 69) / 12.0))
        period = RATE / max(1.0, freq)
        for i in range(length):
            frame = start + i
            if frame >= len(buffer):
                break
            buffer[frame] += (1.0 if (i % period) < period / 2 else -1.0) * gain * 0.6 * env_at(i)
        return

    if kind == 8:
        state = 0x7FFF
        for i in range(length):
            frame = start + i
            if frame >= len(buffer):
                break
            bit = (state ^ (state >> 1)) & 1
            state = (state >> 1) | (bit << 14)
            buffer[frame] += (1.0 if state & 1 else -1.0) * gain * 0.5 * env_at(i)
        return

    if kind == 0:
        offset = voice['sample'] - ROM_BASE
        t, status, freq, loop_start, size = struct.unpack_from('<HHIII', data, offset)
        pcm = data[offset + 16:offset + 16 + size]
        if not pcm:
            return
        base_rate = freq / 1024.0
        base = voice['base'] or 60
        step = 0.84 * (base_rate / RATE) * (2.0 ** ((key - base) / 12.0))
        looping = bool(status & 0x4000) and loop_start < size
        position = 0.0
        for i in range(length):
            frame = start + i
            if frame >= len(buffer):
                break
            if looping and position >= size:
                position = loop_start + (position - size)
            if position >= len(pcm) - 1:
                if not looping:
                    break
                position = float(loop_start)
            left = pcm[int(position)] - 128
            right = pcm[int(position) + 1] - 128
            frac = position - int(position)
            buffer[frame] += (left + (right - left) * frac) / 128.0 * gain * env_at(i)
            position += step


def main():
    if len(sys.argv) < 4:
        print(__doc__)
        return 1
    rom_path, trace_path, out_path = sys.argv[1:4]
    tick_ms = float(sys.argv[4]) if len(sys.argv) > 4 else 1.2255
    key_offset = int(sys.argv[5]) if len(sys.argv) > 5 else -19

    data = open(rom_path, 'rb').read()
    voices = load_voices(data, VOICEGROUP)
    raw = open(trace_path, encoding='utf-8').read().replace('\n', ' ')
    records = []
    for token in raw.split():
        parts = token.split(',')
        if len(parts) != 4:
            continue
        try:
            frame, slot, byte, delta = (int(x) for x in parts)
        except ValueError:
            continue
        records.append((frame, slot, byte, delta))

    notes = []
    for frame, slot, byte, delta in records:
        if byte >= 0x80 or delta < 3:
            continue
        pos = None
        notes.append((frame, slot, byte))
    print('records: %d, note starts: %d' % (len(records), len(notes)))

    # velocity/duration are not in the trace; take them from the ROM bytes that
    # follow the note start recorded earlier in analysis/note_trace_song12.csv
    vel_dur = {}
    try:
        for line in open('analysis/note_trace_song12.csv', encoding='utf-8'):
            parts = line.strip().split(',')
            if len(parts) == 5:
                f, s, k, v, d = (int(x) for x in parts)
                vel_dur[(f, k)] = (v, d)
    except FileNotFoundError:
        pass

    tick = tick_ms / 1000.0
    last_frame = max(n[0] for n in notes) + 60
    seconds = last_frame / FPS
    frames = int(seconds * RATE)
    buffer = [0.0] * frames
    rendered = 0
    for frame, slot, key in notes:
        velocity, duration = vel_dur.get((frame, key), (100, 136))
        start = int(frame / FPS * RATE)
        length = int(duration * tick * RATE)
        voice = voices[SLOT_VOICE.get(slot, 0) % len(voices)]
        render_note(buffer, start, length, key, velocity, voice, data, key_offset)
        rendered += 1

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
    print('wrote %s (%.1f s, %d notes)' % (out_path, seconds, rendered))
    return 0


if __name__ == '__main__':
    sys.exit(main())
