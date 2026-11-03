"""psg_render.py -- 用 GBA 的 PSG 合成方式渲染整首歌。

根据实测（用 mGBA 开关 PSG 声道验证）：
  - 主旋律  = PSG 波形通道（voice type 3，指针指向 32 级 4bit 波形表）
  - 鼓点    = PSG 方波 1/2/4（voice type 1/2 = 方波，type 8 = 噪声）
  - 钢琴/风琴 = FIFO 直接采样（voice type 0）

用法:
  python psg_render.py <rom> <song-index> <out.wav> [seconds] [tick_ms] [voicegroup]
"""

import math
import struct
import sys
import wave

ROM_BASE = 0x08000000
RATE = 13379
MUTED = set()
GAIN = {0: 1.10, 3: 0.05, 1: 0.35, 2: 0.35, 8: 0.30}
SAMPLE_OFFSET = 0
RATE_FACTOR = 0.84
USE_HEADER = True
DEFAULT_VOICEGROUPS = (0x0813AEA4, 0x0813B4A4)


def load_voices(data, table_address, count=128):
    voices = []
    base = table_address - ROM_BASE
    for i in range(count):
        index = base + i * 12
        packed, pointer = struct.unpack_from('<II', data, index)
        kind = packed & 0xFF
        base_note = (packed >> 8) & 0xFF
        voices.append({'type': kind, 'base': base_note, 'sample': pointer})
    return voices


def find_songs(data):
    songs = []
    for off in range(0x200000, 0x300000, 2):
        if off + 8 > len(data):
            break
        count = struct.unpack_from('<H', data, off)[0]
        if not 1 <= count <= 16:
            continue
        table = struct.unpack_from('<I', data, off + 4)[0]
        if table not in DEFAULT_VOICEGROUPS:
            continue
        tracks = [struct.unpack_from('<I', data, off + 8 + i * 4)[0] for i in range(count)]
        if not all(ROM_BASE <= t < ROM_BASE + len(data) for t in tracks):
            continue
        songs.append({'address': ROM_BASE + off, 'tracks': tracks, 'table': table})
    return songs


def scan_track(data, start, end):
    notes = []
    position = start
    voice = 0
    while position + 2 < end:
        key, velocity, duration = data[position], data[position + 1], data[position + 2]
        if key < 0x80 and velocity < 0x80 and duration >= 0x80:
            notes.append((key, velocity, duration, voice))
            position += 3
            continue
        if data[position] == 0xBD:
            voice = data[position + 1]
        position += 1
    return notes


def wave_table(data, pointer, length=16):
    offset = pointer - ROM_BASE
    raw = data[offset:offset + length]
    values = []
    for byte in raw:
        values.append(byte & 0x0F)
        values.append(byte >> 4)
    return values or [0] * 32


def render_note(buffer, start_frame, length_frames, key, velocity, voice, data, voices, key_offset=0):
    if length_frames <= 0:
        return
    gain = min(1.0, velocity / 127.0) * GAIN[voice['type']] if voice['type'] in GAIN else min(1.0, velocity / 127.0) * 0.22
    offset = key_offset if voice['type'] == 3 else 0
    freq = 440.0 * (2.0 ** ((key + offset - 69) / 12.0))
    if freq <= 20 or freq > RATE / 2:
        return
    kind = voice['type']
    if kind in MUTED:
        return
    attack = max(1, int(0.008 * RATE))
    release = max(1, int(0.08 * RATE))
    span = length_frames

    if kind == 3:                      # wave channel
        table = wave_table(data, voice['sample'])
        steps = len(table)
        phase = 0.0
        step = freq * steps / RATE
        for i in range(length_frames):
            frame = start_frame + i
            if frame >= len(buffer):
                break
            value = table[int(phase) % steps] / 15.0 * 2.0 - 1.0
            env = 1.0
            if i < attack:
                env = i / attack
            elif span - i < release:
                env = (span - i) / release
            buffer[frame] += value * gain * env
            phase += step
        return

    if kind in (1, 2):                 # square channels (50% duty)
        period = RATE / freq
        for i in range(length_frames):
            frame = start_frame + i
            if frame >= len(buffer):
                break
            value = 1.0 if (i % period) < period / 2 else -1.0
            env = 1.0
            if i < attack:
                env = i / attack
            elif span - i < release:
                env = (span - i) / release
            buffer[frame] += value * gain * env
        return

    if kind == 8:                      # noise channel
        state = 0x7FFF
        for i in range(length_frames):
            frame = start_frame + i
            if frame >= len(buffer):
                break
            bit = (state ^ (state >> 1)) & 1
            state = (state >> 1) | (bit << 14)
            value = 1.0 if state & 1 else -1.0
            env = 1.0
            if i < attack:
                env = i / attack
            elif span - i < release:
                env = (span - i) / release
            buffer[frame] += value * gain * env
        return

    if kind == 0:                      # direct sound sample (FIFO A/B)
        import struct as _struct
        offset = voice['sample'] - ROM_BASE
        if offset < 0 or offset + 16 > len(data):
            return
        _type, status, freq, loop_start, size = _struct.unpack_from('<HHIII', data, offset)
        data_offset = 16 if USE_HEADER else 0
        pcm = data[offset + data_offset:offset + data_offset + size]
        if not pcm:
            return
        base_rate = freq / 1024.0
        if base_rate <= 0:
            base_rate = RATE
        base = voice['base'] or 60
        step = RATE_FACTOR * (base_rate / RATE) * (2.0 ** ((key - base) / 12.0))
        looping = bool(status & 0x4000) and loop_start < size
        position = 0.0
        for i in range(length_frames):
            frame = start_frame + i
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
            value = (left + (right - left) * frac) / 128.0
            env = 1.0
            if i < attack:
                env = i / attack
            elif span - i < release:
                env = (span - i) / release
            buffer[frame] += value * gain * env
            position += step
        return


def main():
    if len(sys.argv) < 4:
        print(__doc__)
        return 1
    rom_path, index_text, out_path = sys.argv[1:4]
    seconds = float(sys.argv[4]) if len(sys.argv) > 4 else 45.0
    tick_ms = float(sys.argv[5]) if len(sys.argv) > 5 else 1.2
    key_offset = int(sys.argv[6]) if len(sys.argv) > 6 else 0
    global RATE_FACTOR, USE_HEADER
    if len(sys.argv) > 10:
        USE_HEADER = sys.argv[10] == '1'
    if len(sys.argv) > 9:
        RATE_FACTOR = float(sys.argv[9])
    if len(sys.argv) > 8 and sys.argv[8] != 'none':
        for pair in sys.argv[8].split(','):
            k, v = pair.split(':')
            GAIN[int(k)] = float(v)
    if len(sys.argv) > 7 and sys.argv[7] != 'none':
        MUTED.update(int(x) for x in sys.argv[7].split(','))

    data = open(rom_path, 'rb').read()
    songs = find_songs(data)
    song = songs[int(index_text)]
    voices = load_voices(data, song['table'])
    starts = sorted(song['tracks'])

    track_notes = []
    for i, track in enumerate(song['tracks']):
        nxt = starts[starts.index(track) + 1] if starts.index(track) + 1 < len(starts) else track + 0x800
        notes = scan_track(data, track - ROM_BASE, nxt - ROM_BASE)
        print('track %d @0x%08X: %d notes' % (i, track, len(notes)))
        track_notes.append(notes)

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
        while True:
            base_tick = repeat * loop_ticks
            if base_tick * tick > seconds:
                break
            cursor = base_tick
            for key, velocity, duration, voice_index in notes:
                start_frame = int(cursor * tick * RATE)
                length_frames = int(duration * tick * RATE)
                if start_frame >= frames:
                    break
                render_note(buffer, start_frame, length_frames, key, velocity,
                            voices[voice_index % len(voices)], data, voices, key_offset)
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
