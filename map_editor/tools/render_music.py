"""render_music.py -- render an HMCN song from ROM data to WAV.

Data model (reverse engineered, see analysis/music_format.md):

  SongHeader { u16 trackCount; u16 flags; u32 sampleTable; u32 tracks[trackCount]; }

  Track events:
     0x00..0x7F : note  -> key, velocity, duration        (duration optional)
     0xBB        : tempo        (1 operand)
     0xBD        : voice        (1 operand)
     0xBE        : volume       (1 operand)
     0xBF        : expression   (1 operand)
     0xB3        : jump         (4-byte address operand)
     0xD4 / 0xB4 : extended note -> key, velocity, duration (3 operands)
     0xFF        : end

  Sample table at 0x0813AEA4 / 0x0813B4A4: 12-byte records
     { u32 length; u32 data; u16 a; u16 b; }  -- data is signed 8-bit PCM

usage:
  python render_music.py <rom> <song-index> <out.wav> [seconds]
"""

import struct
import sys
import wave

ROM_BASE = 0x08000000
SAMPLE_TABLES = (0x0813AEA4, 0x0813B4A4)
RATE = 13379


class Rom:
    def __init__(self, path):
        self.data = open(path, 'rb').read()

    def u8(self, address):
        return self.data[address - ROM_BASE]

    def u16(self, address):
        return struct.unpack_from('<H', self.data, address - ROM_BASE)[0]

    def u32(self, address):
        return struct.unpack_from('<I', self.data, address - ROM_BASE)[0]

    def bytes_at(self, address, count):
        off = address - ROM_BASE
        return self.data[off:off + count]


def find_songs(rom):
    songs = []
    for off in range(0x200000, 0x300000, 2):
        address = ROM_BASE + off
        count = rom.u16(address)
        if not 1 <= count <= 16:
            continue
        if rom.u32(address + 4) not in SAMPLE_TABLES:
            continue
        tracks = [rom.u32(address + 8 + i * 4) for i in range(count)]
        if not all(ROM_BASE <= t < ROM_BASE + len(rom.data) for t in tracks):
            continue
        songs.append({'address': address, 'tracks': tracks,
                      'table': rom.u32(address + 4)})
    return songs


def load_samples(rom, table_address):
    """Load the 12-byte MP2K voice entries.

    Layout: type, baseNote, pan, sweep, u32 sample pointer, then envelope bytes.
    """
    voices = []
    data = rom.data
    base = table_address - ROM_BASE

    def plausible(index):
        if index + 12 > len(data):
            return None
        packed, pointer, a, b = struct.unpack_from('<IIHH', data, index)
        kind = packed & 0xFF
        base_note = (packed >> 8) & 0xFF
        if kind not in (0, 1, 2, 3, 4, 8):
            return None
        if base_note > 127:
            return None
        if not (ROM_BASE <= pointer < ROM_BASE + len(data)):
            return None
        return {'type': kind, 'base': base_note, 'sample': pointer, 'a': a, 'b': b}

    position = base
    limit = base + 0x800
    while position + 12 <= limit and len(voices) < 256:
        if plausible(position) and plausible(position + 12):
            while True:
                record = plausible(position)
                if not record:
                    break
                voices.append(record)
                position += 12
            continue
        position += 4
    return voices


# Operand counts learned by comparing decoder boundaries with the engine's
# runtime track pointers (see analysis/music_format.md).
OPERANDS = {
    0xB1: 2,
    0xB0: 1, 0xB2: 1, 0xB4: 1, 0xBB: 1, 0xBC: 1, 0xBD: 1, 0xBE: 1, 0xBF: 1, 0xC0: 1,
    0xD5: 4, 0xEA: 4, 0xED: 4, 0xFB: 4, 0xFD: 4,
    0xB3: 4,
}


def operand_count(opcode):
    if opcode in OPERANDS:
        return OPERANDS[opcode]
    return 0


def decode_track(rom, address, max_events=8000):
    """Decode a track.

    Notes are always three bytes: key (< 0x80), velocity, duration.
    Anything >= 0x80 is a command whose operand count comes from operand_count().
    """
    events = []
    pointer = address
    tick = 0
    for _ in range(max_events):
        value = rom.u8(pointer)
        if value == 0xFF:
            break
        if value < 0x80:
            key = value
            velocity = rom.u8(pointer + 1)
            duration = rom.u8(pointer + 2)
            events.append(('note', tick, key, velocity, duration))
            tick += duration
            pointer += 3
            continue
        if value == 0xB3:
            target = rom.u32(pointer + 1)
            if target <= pointer:
                break          # loop point reached
            pointer = target
            continue
        count = operand_count(value)
        argument = rom.u8(pointer + 1) if count >= 1 else 0
        events.append(('op', tick, value, argument))
        pointer += 1 + count
    return events, tick


def render(rom, song, seconds, base_key=60, tick_div=24.0, only_tracks=None, force_voice=None):
    samples = load_samples(rom, song['table'])
    if not samples:
        raise SystemExit('no samples')
    track_events = []
    track_list = song['tracks']
    if only_tracks:
        track_list = [track_list[i] for i in only_tracks if i < len(track_list)]
    for track in track_list:
        events, ticks = decode_track(rom, track)
        track_events.append(events)

    # global tempo/voice per track
    mixes = []
    total_ticks = 0
    for events in track_events:
        tempo = 120
        voice = 0
        volume = 255
        expression = 255
        timeline = []
        for event in events:
            if event[0] == 'op':
                _, tick, opcode, argument = event
                if opcode == 0xBB:
                    tempo = max(1, argument)
                elif opcode == 0xBD:
                    voice = argument
                elif opcode == 0xBE:
                    volume = argument
                elif opcode == 0xBF:
                    expression = argument
                continue
            _, tick, key, velocity, duration = event
            timeline.append({'tick': tick, 'key': key, 'velocity': velocity,
                             'duration': duration, 'tempo': tempo, 'voice': voice,
                             'volume': volume, 'expression': expression})
        if timeline:
            loop_ticks = timeline[-1]['tick'] + timeline[-1]['duration']
            total_ticks = max(total_ticks, loop_ticks)
            # repeat the decoded loop until it covers the requested duration
            needed = int(seconds * 200)
            repeats = max(1, min(64, (needed + max(1, loop_ticks) - 1) // max(1, loop_ticks)))
            expanded = []
            for r in range(repeats):
                for note in timeline:
                    copy = dict(note)
                    copy['tick'] = note['tick'] + r * loop_ticks
                    expanded.append(copy)
            timeline = expanded
        mixes.append(timeline)

    # convert ticks to samples: M4A style, 24 ticks per beat
    frames = int(RATE * seconds)
    buffer = [0.0] * frames

    for timeline in mixes:
        for note in timeline:
            tempo = note['tempo']
            tick_seconds = tick_div / 1000.0
            start = int(note['tick'] * tick_seconds * RATE)
            length = int(note['duration'] * tick_seconds * RATE)
            if start >= frames or length <= 0:
                continue
            index = force_voice if force_voice is not None else note['voice'] % len(samples)
            sample = samples[index]
            if sample['type'] != 0:
                continue
            pcm = rom.bytes_at(sample['sample'], 0x4000)
            if not pcm:
                continue
            # pitch: assume the sample is recorded at C4 (key 60)
            ratio = 2.0 ** ((note['key'] - base_key) / 12.0)
            gain = min(1.0, note['velocity'] / 127.0) * (note['volume'] / 255.0) * (note['expression'] / 255.0)
            gain *= 0.5
            step = ratio
            position = 0.0
            end = min(start + length, frames)
            for i in range(start, end):
                if position >= len(pcm) - 1:
                    break
                left = pcm[int(position)]
                right = pcm[int(position) + 1]
                frac = position - int(position)
                value = (left + (right - left) * frac) - 128
                buffer[i] += value / 128.0 * gain
                position += step

    peak = max(1e-9, max(abs(v) for v in buffer))
    scale = 0.85 / peak
    out = bytearray()
    for value in buffer:
        sample = int(max(-1.0, min(1.0, value * scale)) * 32767)
        out += struct.pack('<h', sample)
    return bytes(out), total_ticks


def main():
    if len(sys.argv) < 4:
        print(__doc__)
        return 1
    rom = Rom(sys.argv[1])
    index = int(sys.argv[2])
    out_path = sys.argv[3]
    seconds = float(sys.argv[4]) if len(sys.argv) > 4 else 30.0
    base_key = int(sys.argv[5]) if len(sys.argv) > 5 else 60
    tick_div = float(sys.argv[6]) if len(sys.argv) > 6 else 1.2
    only_tracks = None
    if len(sys.argv) > 7 and sys.argv[7] != 'all':
        only_tracks = [int(x) for x in sys.argv[7].split(',')]
    force_voice = int(sys.argv[8]) if len(sys.argv) > 8 else 0
    songs = find_songs(rom)
    print('songs found:', len(songs))
    if not 0 <= index < len(songs):
        print('index out of range')
        return 1
    song = songs[index]
    print('song %d @0x%08X tracks %d table 0x%08X' %
          (index, song['address'], len(song['tracks']), song['table']))
    pcm, ticks = render(rom, song, seconds, base_key, tick_div, only_tracks, force_voice)
    with wave.open(out_path, 'wb') as handle:
        handle.setnchannels(1)
        handle.setsampwidth(2)
        handle.setframerate(RATE)
        handle.writeframes(pcm)
    print('wrote %s (%.1f s, %d ticks)' % (out_path, len(pcm) / 2 / RATE, ticks))
    return 0


if __name__ == '__main__':
    sys.exit(main())
