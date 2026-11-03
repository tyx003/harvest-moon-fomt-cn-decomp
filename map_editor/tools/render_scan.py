"""render_scan.py -- 用"扫描三字节音符"的方式渲染整首歌（保守版）。

为什么这样做：命令区的操作码长度还没完全定死，一旦算错就错位、出打碟声。
但音符本身的模式很干净：`key(<0x80), velocity(<0x80), duration(>=0x80)`。

所以这个渲染器不解析命令，只扫描这种三字节组：
  命中 -> 当成音符（时长 = 第三个字节）
  不命中 -> 跳过 1 字节继续找

好处：绝不会因为命令区算错而错位；坏处：命令区的音量和音色变化会被忽略。

用法:
  python render_scan.py <rom> <song-index> <out.wav> [seconds] [tick_ms] [base_key] [voice]
"""

import struct
import sys
import wave

ROM_BASE = 0x08000000
RATE = 13379
SAMPLE_TABLE = 0x0813AEA4


def load_voices(data, table_address, count=128):
    """Load exactly `count` 12-byte voice slots so indices stay aligned."""
    voices = []
    base = table_address - ROM_BASE
    for i in range(count):
        index = base + i * 12
        if index + 12 > len(data):
            voices.append({'type': -1, 'base': 0, 'sample': 0})
            continue
        packed, pointer = struct.unpack_from('<II', data, index)
        kind = packed & 0xFF
        base_note = (packed >> 8) & 0xFF
        if kind > 8 or base_note > 127 or not (ROM_BASE <= pointer < ROM_BASE + len(data)):
            voices.append({'type': -1, 'base': 0, 'sample': 0})
        else:
            voices.append({'type': kind, 'base': base_note, 'sample': pointer})
    return voices


def find_songs(data):
    songs = []
    tables = {0x0813AEA4, 0x0813B4A4}
    for off in range(0x200000, 0x300000, 2):
        address = ROM_BASE + off
        if off + 8 > len(data):
            break
        count = struct.unpack_from('<H', data, off)[0]
        if not 1 <= count <= 16:
            continue
        table = struct.unpack_from('<I', data, off + 4)[0]
        if table not in tables:
            continue
        tracks = [struct.unpack_from('<I', data, off + 8 + i * 4)[0] for i in range(count)]
        if not all(ROM_BASE <= t < ROM_BASE + len(data) for t in tracks):
            continue
        songs.append({'address': address, 'tracks': tracks, 'table': table})
    return songs


def scan_track(data, start, end):
    """Scan for key/velocity/duration triplets; duration must be >= 0x80.

    Also tracks the latest 0xBD (voice) command so each note knows its voice.
    """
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


def main():
    if len(sys.argv) < 4:
        print(__doc__)
        return 1
    rom_path, index_text, out_path = sys.argv[1:4]
    seconds = float(sys.argv[4]) if len(sys.argv) > 4 else 30.0
    tick_ms = float(sys.argv[5]) if len(sys.argv) > 5 else 1.0
    base_key = int(sys.argv[6]) if len(sys.argv) > 6 else 84
    voice = int(sys.argv[7]) if len(sys.argv) > 7 else 0

    data = open(rom_path, 'rb').read()
    songs = find_songs(data)
    index = int(index_text)
    if not 0 <= index < len(songs):
        print('index out of range (songs: %d)' % len(songs))
        return 1
    song = songs[index]
    voices = load_voices(data, song['table'])
    if not voices:
        print('no voices')
        return 1
    base_offset = int(sys.argv[8]) if len(sys.argv) > 8 else 24

    def sample_source(index):
        chosen = voices[index % len(voices)]
        # only plain sample voices (type 0) can be played directly; the others
        # are keysplit/PSG style entries whose true format is not decoded yet
        if chosen['type'] != 0:
            chosen = voices[0]
        offset = chosen['sample'] - ROM_BASE
        return data[offset:offset + 0x4000], chosen['base'] + base_offset

    default_source, _ = sample_source(voice)
    source_cache = {}

    starts = sorted(song['tracks'])
    track_notes = []
    for i, track in enumerate(song['tracks']):
        end = starts[i + 1] if i + 1 < len(starts) else track + 0x800
        index_of = song['tracks'].index(track)
        following = sorted(starts)
        nxt = following[following.index(track) + 1] if following.index(track) + 1 < len(following) else track + 0x800
        notes = scan_track(data, track - ROM_BASE, nxt - ROM_BASE)
        print('track 0x%08X [%d]: %d notes' % (track, index_of, len(notes)))
        track_notes.append(notes)

    total_notes = sum(len(t) for t in track_notes)
    if total_notes == 0:
        print('no notes found')
        return 1

    longest = max(sum(n[2] for n in track) for track in track_notes)
    tick = tick_ms / 1000.0
    duration = max(seconds, longest * tick) + 1.0
    frames = int(duration * RATE)
    buffer = [0.0] * frames

    tick_seconds = tick
    target_ticks = int(duration / tick_seconds)
    for notes in track_notes:
        if not notes:
            continue
        loop_ticks = sum(n[2] for n in notes)
        if loop_ticks <= 0:
            continue
        repeats = max(1, min(64, target_ticks // loop_ticks + 1))
        cursor = 0.0
        order = []
        for r in range(repeats):
            for n in notes:
                order.append(n)
        for key, velocity, dur, note_voice in order:
            start = int(cursor * RATE)
            length = int(dur * tick * RATE)
            if start >= frames:
                break
            cached = source_cache.get(note_voice)
            if cached is None:
                cached = sample_source(note_voice)
                source_cache[note_voice] = cached
            source, voice_base = cached
            base = voice_base if voice_base else base_key
            ratio = 2.0 ** ((key - base) / 12.0)
            gain = min(1.0, velocity / 100.0) * 0.18
            position = 0.0
            end_index = min(start + length, frames)
            attack = max(1, int(0.004 * RATE))
            release = max(1, int(0.06 * RATE))
            span = max(1, end_index - start)
            for i in range(start, end_index):
                if position >= len(source) - 1:
                    break
                left = source[int(position)] - 128
                right = source[int(position) + 1] - 128
                frac = position - int(position)
                offset_in_note = i - start
                env = 1.0
                if offset_in_note < attack:
                    env = offset_in_note / attack
                remaining = span - offset_in_note
                if remaining < release:
                    env *= remaining / release
                buffer[i] += (left + (right - left) * frac) / 128.0 * gain * env
                position += ratio
            cursor += dur * tick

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
    print('wrote %s (%.1f s, %d notes)' % (out_path, len(out) / 2 / RATE, total_notes))
    return 0


if __name__ == '__main__':
    sys.exit(main())
