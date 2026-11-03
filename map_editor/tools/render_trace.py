"""render_trace.py -- 用 note_trace 采集到的"引擎实际音符时间轴"渲染音频。

CSV 格式: frame,slot,key,velocity,duration
  - frame    : 音符被引擎取到的帧号（60 fps）
  - slot     : 轨道槽位
  - key/vel/dur : 音符参数（dur 单位 = tick）

用法:
  python render_trace.py <rom> <trace.csv> <out.wav> [tick_ms] [key_offset]
"""

import struct
import sys
import wave

ROM_BASE = 0x08000000
RATE = 13379
FPS = 60.0
WAVE_VOICE = 40            # 主旋律用 voice 40（波形表 0x0813BB38）
VOICEGROUP = 0x0813AEA4


def wave_table(data, pointer, length=16):
    offset = pointer - ROM_BASE
    raw = data[offset:offset + length]
    values = []
    for byte in raw:
        values.append(byte & 0x0F)
        values.append(byte >> 4)
    return values or [0] * 32


def render_wave(buffer, start, length, key, velocity, table, key_offset):
    freq = 440.0 * (2.0 ** ((key + key_offset - 69) / 12.0))
    if freq <= 20 or freq > RATE / 2:
        return
    steps = len(table)
    step = freq * steps / RATE
    phase = 0.0
    gain = min(1.0, velocity / 127.0) * 0.30
    attack = max(1, int(0.004 * RATE))
    release = max(1, int(0.05 * RATE))
    span = max(1, length)
    for i in range(length):
        frame = start + i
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


def main():
    if len(sys.argv) < 4:
        print(__doc__)
        return 1
    rom_path, csv_path, out_path = sys.argv[1:4]
    tick_ms = float(sys.argv[4]) if len(sys.argv) > 4 else 1.2255
    key_offset = int(sys.argv[5]) if len(sys.argv) > 5 else -19

    data = open(rom_path, 'rb').read()
    voice_offset = VOICEGROUP - ROM_BASE + WAVE_VOICE * 12
    packed, pointer = struct.unpack_from('<II', data, voice_offset)
    table = wave_table(data, pointer)
    print('wave table for voice %d: %s' % (WAVE_VOICE, ''.join('%X' % v for v in table[:16])))

    notes = []
    for line in open(csv_path, encoding='utf-8'):
        line = line.strip()
        if not line:
            continue
        parts = line.split(',')
        if len(parts) != 5:
            continue
        frame, slot, key, vel, dur = (int(x) for x in parts)
        notes.append((frame, slot, key, vel, dur))
    notes.sort()
    print('notes:', len(notes))
    if not notes:
        return 1

    tick = tick_ms / 1000.0
    last_frame = max(n[0] + int(n[4] * tick * FPS) for n in notes)
    seconds = last_frame / FPS + 2.0
    frames = int(seconds * RATE)
    buffer = [0.0] * frames

    for frame, slot, key, vel, dur in notes:
        start = int(frame / FPS * RATE)
        length = int(dur * tick * RATE)
        render_wave(buffer, start, length, key, vel, table, key_offset)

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
