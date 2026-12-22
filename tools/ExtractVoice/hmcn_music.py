#!/usr/bin/env python3
"""hmcn_music.py -- 从 HMCN（牧场物语 矿石镇 中文版）ROM 提取并渲染音乐。

依据反编译工程 D:\\HMcnDecom\\github（src/m4a_1.s, src/m4a.c, include/m4a.h）。

────────────────────────────────────────────────────────────────────────
一、数据结构（都在 ROM 里）
────────────────────────────────────────────────────────────────────────
gSongTable          0x0813BD34    SongEnt[]，每项 8 字节：
                                  { u32 song; u16 ms; u16 me }
                                  index 0 是空占位（track_count = 0）
                                  1..210 共 210 首（含 BGM 和音效）

struct Song（变长，紧跟 track_count 个 part 指针）：
        +00 u8  track_count
        +01 u8  block_count
        +02 u8  priority
        +03 u8  reverb
        +04 u32 tone          -> ToneData[128]
        +08 u32 part[track_count]   每条轨道的字节码地址

struct ToneData（12 字节，音色条目）：
        +00 u8  kind          &7: 0=DS采样 1=方波1 2=方波2 3=波形 4=噪声
                              &0x40: 键位分裂   &0x80: 节奏（鼓组）
        +01 u8  key           基准音（DS 采样）
        +02 u8  length        兼容音长度 / CGB 电平
        +03 u8  pan_sweep     声像/扫频/占空比
        +04 u32 wav           DS: -> WaveData；CGB3: 波形表 16 字节；
                              鼓组/键位分裂: -> ToneData 表
        +08 u8  attack  +09 u8 decay  +0A u8 sustain  +0B u8 release

struct WaveData（16 字节头 + PCM）：
        +00 u16 kind
        +02 u8  status
        +03 u8  flags         0x40 = 循环
        +04 u32 freq          采样率 = freq / 1024（单位 Hz）
        +08 u32 loop_start    循环起点（样本）
        +0C u32 size          样本数
        +10 i8  data[size]    有符号 8 位 PCM

其他表：
        gClockTable   0x0813AE40   0x34 字节：音符时值/等待长度（tick）
        gMPlayJumpTableTemplate 0x0813ABCC  36 项命令处理函数表
        gScaleTable   0x0813AC5C   频率换算表
        gFreqTable    0x0813AD10   u32[12]
        gCgbScaleTable 0x0813AD58  CGB 频率表
        gCgbFreqTable 0x0813ADDC   u16[12]
        gNoiseTable   0x0813ADF4   u8[60]（噪声参数）

────────────────────────────────────────────────────────────────────────
二、轨道字节码（MPlayMain 的 dispatch）
────────────────────────────────────────────────────────────────────────
  字节 >= 0x80 → 这是新的“opcode 字节”，指针前移
  字节 <  0x80 → 复用上一次的 opcode（running status），该字节是负载

  0x80..0xB0  wait：等待 gClockTable[op-0x80] 个 tick
  0xB1..0xCE  命令：查 36 项处理函数表 [op-0xB1]
                0xB1 fine 0xB2 goto 0xB3 patt 0xB4 pend 0xB5 rept
                0xB9 prio 0xBA tempo 0xBB keyshift 0xBC voice(音色)
                0xBD vol 0xBE pan 0xBF bend 0xC0 bendr 0xC1 lfos ...
  0xCF..0xFF  音符：门长 = gClockTable[op-0xCF]
              负载（字节 <0x80 才算，遇 >=0x80 结束）：
                key（音高，可省）  velocity（可省，省略时沿用上一次）
                gate_add（可省，加到门长上）

  时值换算：
          ply_tempo:  tempo_d = tempo*2;  tempo_i = (tempo_d*tempo_u)>>8
          MPlayMain:  每 VBlank  frame: tempo_c += tempo_i
                      while tempo_c >= 150: 走一个 tick; tempo_c -= 150
          VBlank = 59.7275 Hz  →  ticks/s = 59.7275 * 2*tempo / 150

────────────────────────────────────────────────────────────────────────
三、命令行
────────────────────────────────────────────────────────────────────────
  python hmcn_music.py --list
  python hmcn_music.py --extract 0-210 --out out/
  python hmcn_music.py --extract 13 --out out/ --seconds 48
  python hmcn_music.py --extract 0-210 --midi --out out/

  --extract 接受 "13"、"0-143"、"1,3,5-9" 形式；0 是占位（无轨道）。
  --seconds 省略时按轨道循环点自动计算整首长度。
"""

import argparse
import os
import struct
import sys
import wave

import numpy as np

# ── ROM 地址 ────────────────────────────────────────────────────────────
ROM_BASE = 0x08000000
SONG_TABLE = 0x0813BD34
CLOCK_TABLE = 0x0813AE40
SCALE_TABLE = 0x0813AC5C
FREQ_TABLE = 0x0813AD10
CGB_SCALE_TABLE = 0x0813AD58
CGB_FREQ_TABLE = 0x0813ADDC
NOISE_TABLE = 0x0813ADF4

# ── 音频常量 ────────────────────────────────────────────────────────────
OUT_RATE = 13379          # SOUND_MODE_FREQ_13379
VBLANK_HZ = 59.7275       # LCD refresh rate
FRAMES_PER_SEC = VBLANK_HZ
DUTY = (0.125, 0.25, 0.5, 0.75)
MAX_SONG_ENTRIES = 256


# ────────────────────────────────────────────────────────────────────────
# ROM 访问
# ────────────────────────────────────────────────────────────────────────
class Rom:
    def __init__(self, path):
        self.data = open(path, "rb").read()
        self.clock = self.data[CLOCK_TABLE - ROM_BASE:CLOCK_TABLE - ROM_BASE + 0x34]
        self.scale = self.data[SCALE_TABLE - ROM_BASE:SCALE_TABLE - ROM_BASE + 192]
        self.freq = struct.unpack_from("<16I", self.data, FREQ_TABLE - ROM_BASE)
        self.cgb_scale = self.data[CGB_SCALE_TABLE - ROM_BASE:CGB_SCALE_TABLE - ROM_BASE + 0xB0]
        self.cgb_freq = struct.unpack_from("<12H", self.data, CGB_FREQ_TABLE - ROM_BASE)
        self.noise = self.data[NOISE_TABLE - ROM_BASE:NOISE_TABLE - ROM_BASE + 60]

    def u8(self, addr):
        return self.data[addr - ROM_BASE]

    def u16(self, addr):
        return struct.unpack_from("<H", self.data, addr - ROM_BASE)[0]

    def u32(self, addr):
        return struct.unpack_from("<I", self.data, addr - ROM_BASE)[0]

    def s8(self, addr):
        return struct.unpack_from("<b", self.data, addr - ROM_BASE)[0]


# ────────────────────────────────────────────────────────────────────────
# 音色
# ────────────────────────────────────────────────────────────────────────
class Tone:
    __slots__ = ("kind", "key", "length", "pan_sweep", "wav",
                 "attack", "decay", "sustain", "release")

    def __init__(self, rom, addr):
        self.kind = rom.u8(addr)
        self.key = rom.u8(addr + 1)
        self.length = rom.u8(addr + 2)
        self.pan_sweep = rom.u8(addr + 3)
        self.wav = rom.u32(addr + 4)
        self.attack = rom.u8(addr + 8)
        self.decay = rom.u8(addr + 9)
        self.sustain = rom.u8(addr + 10)
        self.release = rom.u8(addr + 11)


class WaveData:
    __slots__ = ("kind", "status", "flags", "freq", "loop_start", "size", "pcm")

    def __init__(self, rom, addr):
        self.kind = rom.u16(addr)
        self.status = rom.u8(addr + 2)
        self.flags = rom.u8(addr + 3)
        self.freq = rom.u32(addr + 4)
        self.loop_start = rom.u32(addr + 8)
        self.size = rom.u32(addr + 12)
        offset = addr - ROM_BASE + 16
        self.pcm = np.frombuffer(rom.data, dtype=np.int8, count=self.size,
                                 offset=offset).astype(np.float64) / 128.0

    @property
    def looped(self):
        return bool(self.flags & 0xC0) and 0 < self.loop_start < self.size


# ────────────────────────────────────────────────────────────────────────
# 轨道解码
# ────────────────────────────────────────────────────────────────────────
class TrackState:
    """一条轨道在播放过程中的可变状态。"""
    __slots__ = ("voice", "vol", "pan", "keysh", "bend", "bendr", "tune",
                 "vel", "running", "vol_x", "pan_x", "prio")

    def __init__(self):
        self.voice = 0
        self.vol = 100          # 引擎初始 0x64
        self.pan = 0x40
        self.keysh = 0
        self.bend = 0
        self.bendr = 2
        self.tune = 0
        self.vel = 0
        self.running = 0
        self.vol_x = 0x40
        self.pan_x = 0
        self.prio = 0


class Note:
    __slots__ = ("tick", "key", "vel", "gate", "voice", "vol", "pan",
                 "keysh", "bend", "bendr", "tune")

    def __init__(self, tick, key, vel, gate, voice, vol, pan, keysh, bend, bendr, tune):
        self.tick = tick
        self.key = key
        self.vel = vel
        self.gate = gate
        self.voice = voice
        self.vol = vol
        self.pan = pan
        self.keysh = keysh
        self.bend = bend
        self.bendr = bendr
        self.tune = tune


def decode_part(rom, start, max_ticks=None):
    """按 MPlayMain 语义执行一条轨道的字节码。

    返回 (notes, tempo_events, loop_start_tick, loop_end_tick)。
    检测到状态（位置/栈/重复计数/running status）首次重复时停止，得到循环区间。
    """
    st = TrackState()
    notes = []
    tempos = []
    pos = start
    tick = 0
    stack = []
    rept = 0
    seen = {}
    safety = 0
    limit = max_ticks if max_ticks is not None else 10_000_000
    loop_start = None
    loop_end = None

    while tick < limit and safety < 2_000_000:
        safety += 1
        key_state = (pos, tuple(stack), rept, st.running)
        if key_state in seen and loop_start is None:
            loop_start = seen[key_state]
            loop_end = tick
            break
        seen.setdefault(key_state, tick)

        b = rom.u8(pos)
        if b >= 0x80:
            pos += 1
            if b >= 0xBD:
                st.running = b
            op = b
        else:
            op = st.running

        # 音符 0xCF..0xFF
        if op >= 0xCF:
            gate = rom.clock[op - 0xCF]
            key = None
            vel = None
            if rom.u8(pos) < 0x80:
                key = rom.u8(pos)
                pos += 1
            if rom.u8(pos) < 0x80:
                vel = rom.u8(pos)
                st.vel = vel
                pos += 1
            if vel is None:
                vel = st.vel
            if rom.u8(pos) < 0x80:
                gate += rom.u8(pos)
                pos += 1
            notes.append(Note(tick, key, vel, gate, st.voice, st.vol, st.pan,
                              st.keysh, st.bend, st.bendr, st.tune))
            continue

        # 等待 0x80..0xB0
        if op <= 0xB0:
            tick += rom.clock[op - 0x80]
            continue

        # 命令 0xB1..0xCE
        cmd = op - 0xB1
        if cmd == 0:            # fine：结束
            break
        if cmd == 1:            # goto
            pos = rom.u32(pos)
            continue
        if cmd == 2:            # patt
            stack.append(pos + 4)
            pos = rom.u32(pos)
            continue
        if cmd == 3:            # pend
            if stack:
                pos = stack.pop()
            continue
        if cmd == 4:            # rept
            cnt = rom.u8(pos)
            if cnt == 0:
                pos = rom.u32(pos + 1)
                continue
            rept += 1
            if rept >= cnt:
                rept = 0
                pos += 5
            else:
                pos += 1
            continue
        if cmd == 8:            # memacc
            pos += 2
            continue
        if cmd == 9:            # prio
            st.prio = rom.u8(pos)
            pos += 1
            continue
        if cmd == 10:           # tempo
            v = rom.u8(pos)
            tempos.append((tick, v))
            pos += 1
            continue
        if cmd == 11:           # keyshift
            st.keysh = rom.s8(pos)
            pos += 1
            continue
        if cmd == 12:           # voice
            st.voice = rom.u8(pos)
            pos += 1
            continue
        if cmd == 13:           # vol
            st.vol = rom.u8(pos)
            pos += 1
            continue
        if cmd == 14:           # pan
            st.pan = rom.u8(pos)
            pos += 1
            continue
        if cmd == 15:           # bend
            st.bend = rom.s8(pos) - 0x40
            pos += 1
            continue
        if cmd == 16:           # bendr
            st.bendr = rom.u8(pos)
            pos += 1
            continue
        if cmd in (17, 18, 19, 20):   # lfos lfodl mod modt
            pos += 1
            continue
        if cmd == 23:           # tune
            st.tune = rom.s8(pos) - 0x40
            pos += 1
            continue
        if cmd == 27:           # port
            pos += 1
            continue
        if cmd == 28:           # xcmd
            sub = rom.u8(pos)
            pos += 1
            if sub == 0x08:     # xtype
                pos += 2
            elif sub in (0x09, 0x0A, 0x0B, 0x0C, 0x0D, 0x0E, 0x0F):
                pos += 1
            continue
        if cmd == 29:           # endtie
            continue
        pos += 1                # 其它未知单字节命令

    return notes, tempos, loop_start, loop_end


# ────────────────────────────────────────────────────────────────────────
# 频率换算（引擎原公式）
# ────────────────────────────────────────────────────────────────────────
def midi_key_to_freq(rom, wav_freq, key, fine_adjust=0):
    if key > 178:
        key = 178
        fine_adjust = 255
    if key < 0:
        key = 0
    v1 = rom.scale[key]
    val1 = rom.freq[v1 & 0xF] >> (v1 >> 4)
    v2 = rom.scale[key + 1]
    val2 = rom.freq[v2 & 0xF] >> (v2 >> 4)
    fine = (fine_adjust << 24) & 0xFFFFFFFF
    inner = ((val2 - val1) * fine) >> 32
    return (wav_freq * ((val1 + inner) & 0xFFFFFFFF)) >> 32


def cgb_freq_reg(rom, key):
    """MidiKeyToCgbFreq：返回写入 NRx3/NRx4 的 11 位频率 + 2048。"""
    if key <= 35:
        key = 0
        fine = 0
    else:
        key -= 36
        if key > 130:
            key = 130
            fine = 255
        else:
            fine = 0
    v1 = rom.cgb_scale[key]
    val1 = rom.cgb_freq[v1 & 0xF] >> (v1 >> 4)
    v2 = rom.cgb_scale[key + 1]
    val2 = rom.cgb_freq[v2 & 0xF] >> (v2 >> 4)
    return val1 + ((fine * (val2 - val1)) >> 8) + 2048


def cgb_hz(rom, key, ch):
    if ch == 4:
        if key <= 20:
            k = 0
        else:
            k = min(59, key - 21)
        return rom.noise[k]          # NR43 值
    reg = cgb_freq_reg(rom, key)
    x = reg & 0x7FF
    if ch == 3:
        return 65536.0 / (2048 - x)
    return 131072.0 / (2048 - x)


# ────────────────────────────────────────────────────────────────────────
# 渲染
# ────────────────────────────────────────────────────────────────────────
def ds_envelope(n, attack, decay, sustain, release, gate_frames):
    """按 SoundMainRam 的每 VBlank 步进模型计算 0..1 包络。"""
    t = np.arange(n) * (FRAMES_PER_SEC / OUT_RATE)  # 已经过 VBlank 数
    sus = sustain / 255.0
    if attack > 0:
        env = np.minimum(1.0, t * attack / 255.0)
        att_frames = 255.0 / attack
    else:
        env = np.zeros(n)
        att_frames = 0.0
    if decay > 0:
        after = np.maximum(0.0, t - att_frames)
        env = np.where(t < att_frames, env,
                       np.maximum(sus, np.power(decay / 256.0, after)))
    else:
        env = np.where(t < att_frames, env, sus)
    if release > 0:
        after_gate = np.maximum(0.0, t - gate_frames)
        env = env * np.power(release / 256.0, after_gate)
    else:
        env = np.where(t <= gate_frames, env, 0.0)
    return np.clip(env, 0.0, 1.0)


def render_song(rom, song_index, seconds=None):
    """解码并渲染 gSongTable[song_index]；返回 (L, R, info)。"""
    song_ptr = rom.u32(SONG_TABLE + song_index * 8)
    track_count = rom.u8(song_ptr)
    if track_count == 0:
        raise ValueError("song %d 是空占位（track_count=0）" % song_index)
    tone_base = rom.u32(song_ptr + 4)
    parts = [rom.u32(song_ptr + 8 + 4 * i) for i in range(track_count)]

    tracks = []
    tempos = {}
    loop_ends = []
    infos = []
    for part in parts:
        notes, tempo_events, loop_start, loop_end = decode_part(rom, part)
        tracks.append(notes)
        infos.append((notes, tempo_events, loop_start, loop_end))
        for t, v in tempo_events:
            tempos.setdefault(t, v)
        if loop_end is not None:
            loop_ends.append(loop_end)
    tempo_marks = sorted(tempos.items()) or [(0, 120)]
    if not tempo_marks:
        tempo_marks = [(0, 120)]

    total_tick = max(loop_ends) if loop_ends else 0
    if total_tick:
        # 每条轨道在总长度内按自己的循环段重复
        for ti, (notes, tempo_events, loop_start, loop_end) in enumerate(infos):
            if loop_end is None:
                continue
            period = loop_end - loop_start
            if period <= 0:
                continue
            intro = [n for n in notes if n.tick < loop_start]
            body = [n for n in notes if loop_start <= n.tick < loop_end]
            extended = list(intro)
            k = 0
            while loop_start + k * period < total_tick:
                for n in body:
                    tick = n.tick + k * period
                    if tick >= total_tick:
                        break
                    nn = Note(tick, n.key, n.vel, n.gate, n.voice, n.vol, n.pan,
                              n.keysh, n.bend, n.bendr, n.tune)
                    extended.append(nn)
                k += 1
            tracks[ti] = extended

    def tick_to_sec(tick):
        sec = 0.0
        cur = 0
        tempo = tempo_marks[0][1]
        for t, v in tempo_marks:
            if t >= tick:
                break
            sec += (t - cur) / (VBLANK_HZ * 2 * tempo / 150.0)
            cur = t
            tempo = v
        sec += (tick - cur) / (VBLANK_HZ * 2 * tempo / 150.0)
        return sec

    if seconds is None:
        end_tick = max(loop_ends) if loop_ends else 0
        if not end_tick:
            end_tick = max((n.tick + n.gate for notes in tracks for n in notes),
                           default=0) + 48
        seconds = tick_to_sec(end_tick)

    total = int(seconds * OUT_RATE)
    left = np.zeros(total)
    right = np.zeros(total)
    tones = {}

    def tone_at(idx):
        if idx not in tones:
            tones[idx] = Tone(rom, tone_base + idx * 12)
        return tones[idx]

    rendered = 0
    for notes in tracks:
        for note in notes:
            if note.key is None:
                continue
            t0 = tick_to_sec(note.tick)
            t1 = tick_to_sec(note.tick + note.gate)
            if t0 >= seconds or t1 <= t0:
                continue
            s0 = int(t0 * OUT_RATE)
            s1 = min(total, int(t1 * OUT_RATE))
            n = s1 - s0
            if n <= 0:
                continue

            tone = tone_at(note.voice)
            if tone.kind & 0x80:                 # 节奏 / 鼓组
                idx = note.key
                if tone.kind & 0x40:             # 键位分裂
                    idx = rom.u8(tone.wav + note.key)
                tone = Tone(rom, tone.wav + idx * 12)
            elif tone.kind & 0x40:               # 键位分裂
                idx = rom.u8(tone.wav + note.key)
                tone = Tone(rom, tone.wav + idx * 12)

            keysh = note.keysh + (note.tune + note.bend * note.bendr) * 4 / 256.0
            key_eff = note.key + keysh

            # 音量：TrkVolPitSet + ChnVolSetAsm
            x = (note.vol * 0x40) >> 5
            y = 2 * (note.pan - 64)
            vol_mr = ((y + 128) * x) >> 8
            vol_ml = ((127 - y) * x) >> 8
            vol_r = min(255, (note.vel * 128 * vol_mr) >> 14)
            vol_l = min(255, (note.vel * 127 * vol_ml) >> 14)
            gain_l = vol_l / 255.0
            gain_r = vol_r / 255.0

            ch = tone.kind & 7
            tsec = np.arange(n) / OUT_RATE

            if ch == 0:
                if tone.wav < ROM_BASE:
                    continue
                wd = WaveData(rom, tone.wav)
                if wd.size <= 1:
                    continue
                ki = int(np.floor(key_eff))
                pit = int((key_eff - ki) * 256) & 0xFF
                rate = midi_key_to_freq(rom, wd.freq, ki, pit)
                step = rate / OUT_RATE
                if step <= 0:
                    continue
                p = np.arange(n) * step
                if wd.looped:
                    p = np.where(p < wd.size, p,
                                 wd.loop_start + np.mod(p - wd.size, wd.size - wd.loop_start))
                    valid = p < wd.size - 1
                else:
                    valid = p < wd.size - 1
                idxs = p.astype(np.int64)
                frac = p - idxs
                vals = np.zeros(n)
                good = valid & (idxs < len(wd.pcm) - 1)
                vals[good] = (wd.pcm[idxs[good]] * (1 - frac[good]) +
                              wd.pcm[idxs[good] + 1] * frac[good])
                env = ds_envelope(n, tone.attack, tone.decay, tone.sustain,
                                  tone.release, (t1 - t0) * FRAMES_PER_SEC)
                vals = vals * env
                left[s0:s1] += vals * gain_l * 0.55
                right[s0:s1] += vals * gain_r * 0.55
                rendered += 1
                continue

            # CGB 通道
            if ch == 3:                       # 波形通道
                if tone.wav < ROM_BASE:
                    continue
                table = np.frombuffer(rom.data, dtype=np.uint8, count=16,
                                      offset=tone.wav - ROM_BASE)
                steps = np.zeros(32)
                steps[0::2] = table & 0xF
                steps[1::2] = table >> 4
                steps = steps / 7.5 - 1.0
                f = cgb_hz(rom, int(round(key_eff)), 3)
                vals = steps[((tsec * f * 32) % 32).astype(int)]
            elif ch in (1, 2):                # 方波
                f = cgb_hz(rom, int(round(key_eff)), ch)
                duty = DUTY[min(3, tone.wav)]
                vals = np.where((tsec * f) % 1.0 < duty, 1.0, -1.0)
            else:                             # 噪声
                nr43 = rom.noise[min(59, max(0, int(round(key_eff)) - 21))] \
                    if key_eff > 20 else rom.noise[0]
                r = (nr43 & 7) or 0.5
                shift = (nr43 >> 4) & 0xF
                clock = 524288.0 / r / (1 << (shift + 1))
                rng = np.random.default_rng(0xC0FFEE + note.tick)
                raw = rng.integers(0, 2, size=n) * 2 - 1
                hold = max(1, int(OUT_RATE / clock))
                vals = np.repeat(raw[::hold], hold)[:n]
                if len(vals) < n:
                    vals = np.pad(vals, (0, n - len(vals)))
            if tone.attack == 0:
                env = np.ones(n)
            else:
                env = np.minimum(1.0, tsec / (tone.attack / 64.0 * 15.0))
            sus = tone.sustain / 15.0
            if tone.decay:
                env = np.maximum(sus, env * np.exp(-tsec / (tone.decay / 64.0 * 7.5)))
            vals = vals * env
            left[s0:s1] += vals * gain_l * 0.30
            right[s0:s1] += vals * gain_r * 0.30
            rendered += 1

    peak = max(1e-9, abs(left).max() if total else 1.0, abs(right).max() if total else 1.0)
    scale = 0.85 / peak
    left *= scale
    right *= scale
    info = {
        "song": song_index,
        "song_ptr": song_ptr,
        "tracks": track_count,
        "notes": rendered,
        "seconds": seconds,
        "tick_loop_end": max(loop_ends) if loop_ends else None,
    }
    return left, right, info


def write_wav(path, left, right):
    out = np.zeros((len(left), 2), dtype=np.int16)
    out[:, 0] = np.clip(left * 32767, -32768, 32767).astype(np.int16)
    out[:, 1] = np.clip(right * 32767, -32768, 32767).astype(np.int16)
    with wave.open(path, "wb") as w:
        w.setnchannels(2)
        w.setsampwidth(2)
        w.setframerate(OUT_RATE)
        w.writeframes(out.tobytes())


# ────────────────────────────────────────────────────────────────────────
# 命令行
# ────────────────────────────────────────────────────────────────────────
def parse_range(text):
    """解析 "13"、"0-143"、"1,3,5-9" → [int, ...]"""
    result = []
    for part in text.split(","):
        part = part.strip()
        if not part:
            continue
        if "-" in part:
            a, b = part.split("-", 1)
            result.extend(range(int(a), int(b) + 1))
        else:
            result.append(int(part))
    return result


def cmd_list(rom):
    print("%5s  %-10s %-8s %-6s %s" % ("idx", "song", "tracks", "prio", "ms/me"))
    for i in range(MAX_SONG_ENTRIES):
        off = SONG_TABLE + i * 8 - ROM_BASE
        if off + 8 > len(rom.data):
            break
        song_ptr, ms, me = struct.unpack_from("<IHH", rom.data, off)
        if song_ptr < ROM_BASE or song_ptr >= ROM_BASE + len(rom.data):
            break
        tracks = rom.u8(song_ptr)
        prio = rom.u8(song_ptr + 2)
        print("%5d  0x%08X  %-8d %-6d %d/%d" % (i, song_ptr, tracks, prio, ms, me))


def cmd_extract(rom, indices, out_dir, seconds):
    os.makedirs(out_dir, exist_ok=True)
    for i in indices:
        try:
            left, right, info = render_song(rom, i, seconds)
        except Exception as exc:
            print("song %d: skip (%s)" % (i, exc))
            continue
        name = "song%03d.wav" % i
        write_wav(os.path.join(out_dir, name), left, right)
        print("song %3d: tracks=%d notes=%d  %.1fs  -> %s"
              % (i, info["tracks"], info["notes"], info["seconds"], name))


def main(argv=None):
    parser = argparse.ArgumentParser(
        description="从 HMCN ROM 提取音乐（依据反编译的 M4A 引擎语义）")
    parser.add_argument("--rom", default=r"D:\Gba\HMCN.gba", help="ROM 路径")
    parser.add_argument("--list", action="store_true", help="列出歌曲表")
    parser.add_argument("--extract", help='要导出的歌曲索引，如 "13" 或 "0-143"')
    parser.add_argument("--out", default="music_out", help="输出目录")
    parser.add_argument("--seconds", type=float, default=None,
                        help="渲染时长（默认：自动按循环点取整首）")
    args = parser.parse_args(argv)

    rom = Rom(args.rom)
    if args.list:
        cmd_list(rom)
        return 0
    if args.extract:
        indices = parse_range(args.extract)
        cmd_extract(rom, indices, args.out, args.seconds)
        return 0
    parser.print_help()
    return 0


if __name__ == "__main__":
    sys.exit(main())
