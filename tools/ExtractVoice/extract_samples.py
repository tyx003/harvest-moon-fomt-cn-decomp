#!/usr/bin/env python3
"""extract_samples.py -- 从 HMCN（牧场物语：矿石镇的伙伴们 中文版）ROM 导出全部音色与采样。

和 m4a_emu.py（跑真实引擎渲染整首歌）互补：本脚本只把“原料”摊开导出，
方便查看/替换/做导入。依据反编译工程里的 M4A 数据结构：

  ToneData（音色条目，12 字节）——两张表，各 128 条：
      gVoicegroupA @ 0x0813AEA4
      gVoicegroupB @ 0x0813B4A4
      +00 u8  kind      低 3 位：0=DirectSound 1=方波1 2=方波2 3=波形 4=噪声
                        bit 6 = 键位分裂；bit 7 = 鼓组（wav 指向 ToneData 数组）
      +01 u8  key       基准音（DS 采样的根音）
      +02 u8  length
      +03 u8  pan_sweep
      +04 u32 wav       DS: WaveData*；CGB3: 16 字节波形表；
                        方波: 占空比；噪声: NR43；鼓组: ToneData[] 表
      +08..+0B u8 attack, decay, sustain, release

  WaveData（采样，16 字节头 + 数据）：
      +00 u16 kind      +02 u8 status   +03 u8 flags（0x40 = 循环）
      +04 u32 freq      采样率 = freq / 1024
      +08 u32 loop_start                +0C u32 size（字节数）
      +10 i8  data[size]                有符号 8 位单声道 PCM

本脚本的输出：
  <outdir>/samples/*.wav     每个 DS 采样一个 WAV（16-bit 单声道，按原采样率）
  <outdir>/waves/*.bin       CGB3 波形表（16 字节 = 32 个 4bit 采样）
  <outdir>/waves/*.wav       上面每个波形表的 1 秒 / 440 Hz 试听
  <outdir>/samples_manifest.csv   条目清单（地址/采样率/循环点/大小/文件）

用法：
  python extract_samples.py                          # 自动找 HMCN.gba，输出到 ./music
  python extract_samples.py HMCN.gba music
  python extract_samples.py --rom HMCN.gba --out music

风险提示：HMCN 的语音采样里有两条 WaveData 的 freq 字段超出常规采样率范围
（A/voice14、A/voice48），本脚本按 4000..44100 Hz 的范围做回退（记在
manifest 的 freq_raw 里，rate 写成 13379），其余采样一律用 freq/1024。
"""

import argparse
import csv
import os
import struct
import sys
import wave

# ── ROM 地址 ────────────────────────────────────────────────────────────
ROM_BASE = 0x08000000
# 两张音色表（各 128 条 ToneData，每条 12 字节）
VOICEGROUPS = (
    ("A", 0x0813AEA4),
    ("B", 0x0813B4A4),
)
HERE = os.path.dirname(os.path.abspath(__file__))

# 采样率合法范围（导出用）；超出则回退到引擎默认输出率
MIN_RATE = 4000
MAX_RATE = 44100
FALLBACK_RATE = 13379
# 鼓组表最多按 64 条扫描（实际本作 43 条）
DRUM_TABLE_MAX = 64

MANIFEST_FIELDS = ["group", "voice", "kind", "key", "address", "rate",
                   "freq_raw", "loop_start", "size", "looped", "file"]


# ── 低层读写 ────────────────────────────────────────────────────────────
def u8(rom, addr):
    return rom[addr - ROM_BASE]


def u16(rom, addr):
    return struct.unpack_from("<H", rom, addr - ROM_BASE)[0]


def u32(rom, addr):
    return struct.unpack_from("<I", rom, addr - ROM_BASE)[0]


# ── 结构解析 ────────────────────────────────────────────────────────────
def read_tone(rom, addr):
    """读一条 ToneData（12 字节）。"""
    return {
        "kind": u8(rom, addr),
        "key": u8(rom, addr + 1),
        "length": u8(rom, addr + 2),
        "pan_sweep": u8(rom, addr + 3),
        "wav": u32(rom, addr + 4),
        "attack": u8(rom, addr + 8),
        "decay": u8(rom, addr + 9),
        "sustain": u8(rom, addr + 10),
        "release": u8(rom, addr + 11),
    }


def read_wavedata(rom, addr):
    """读一个 WaveData 头 + PCM。越界/非法返回 None。"""
    kind = u16(rom, addr)
    status = u8(rom, addr + 2)
    flags = u8(rom, addr + 3)
    freq = u32(rom, addr + 4)
    loop_start = u32(rom, addr + 8)
    size = u32(rom, addr + 12)
    offset = addr - ROM_BASE + 16
    if offset < 0 or offset + size > len(rom):
        return None
    return {
        "kind": kind, "status": status, "flags": flags, "freq": freq,
        "loop_start": loop_start, "size": size,
        "pcm": rom[offset:offset + size],
    }


def write_pcm_wav(path, pcm, rate):
    """把 i8 PCM 转成 16-bit 单声道 WAV 写出。"""
    out = bytearray()
    for b in pcm:
        v = (b - 256) if b > 127 else b
        out += struct.pack("<h", v * 256)
    with wave.open(path, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(rate)
        w.writeframes(bytes(out))


def export_sample(rom, wav_addr, path, rows, group, voice, kind, key):
    """导出一个 DS 采样 WAV，并追加 manifest 行。返回是否成功。"""
    wd = read_wavedata(rom, wav_addr)
    if wd is None or wd["size"] < 4:
        return False
    rate = wd["freq"] / 1024.0
    if not (MIN_RATE <= rate <= MAX_RATE):
        rate = FALLBACK_RATE
    rate = int(round(rate))
    write_pcm_wav(path, wd["pcm"], rate)
    rows.append({
        "group": group, "voice": voice, "kind": kind, "key": key,
        "address": "0x%08X" % wav_addr, "rate": rate,
        "freq_raw": wd["freq"], "loop_start": wd["loop_start"],
        "size": wd["size"], "looped": int(bool(wd["flags"] & 0xC0)),
        "file": os.path.basename(path),
    })
    return True


def export_wave_table(rom, addr, path_bin, path_wav, rows, group, voice, key):
    """导出一个 CGB3 波形表：16 字节原始数据 + 1 秒试听 WAV。"""
    raw = rom[addr - ROM_BASE:addr - ROM_BASE + 16]
    if len(raw) < 16:
        return False
    with open(path_bin, "wb") as f:
        f.write(raw)
    # 试听：440 Hz，1 秒，按 32 个 nibble 循环
    steps = []
    for b in raw:
        steps.append(b & 0xF)
        steps.append(b >> 4)
    rate = FALLBACK_RATE
    frames = rate
    out = bytearray()
    phase = 0.0
    for _ in range(frames):
        v = steps[int(phase) % 32] / 7.5 - 1.0
        out += struct.pack("<h", int(v * 20000))
        phase += 440.0 * 32 / rate
    with wave.open(path_wav, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(rate)
        w.writeframes(bytes(out))
    rows.append({
        "group": group, "voice": voice, "kind": "wave", "key": key,
        "address": "0x%08X" % addr, "rate": 0,
        "freq_raw": 0, "loop_start": 0, "size": 16, "looped": 0,
        "file": "waves/%s" % os.path.basename(path_bin),
    })
    return True


def main(argv=None):
    ap = argparse.ArgumentParser(
        description="从 HMCN ROM 导出全部音色采样（DS WAV + CGB 波形表）。")
    ap.add_argument("rom_pos", nargs="?", help="HMCN.gba（同 --rom）")
    ap.add_argument("out_pos", nargs="?", help="输出目录（同 --out）")
    ap.add_argument("--rom", default=None, help="HMCN.gba 路径")
    ap.add_argument("--out", default="music", help="输出目录（默认 ./music）")
    args = ap.parse_args(argv)

    rom_path = args.rom or args.rom_pos
    if not rom_path:
        for cand in (os.environ.get("HMCN_ROM"),
                     os.path.join(os.getcwd(), "HMCN.gba"),
                     os.path.abspath(os.path.join(HERE, "..", "..", "HMCN.gba"))):
            if cand and os.path.isfile(cand):
                rom_path = cand
                break
    if not rom_path or not os.path.isfile(rom_path):
        ap.error("找不到 HMCN.gba，请用 --rom 指定")
    outdir = args.out_pos or args.out

    with open(rom_path, "rb") as f:
        rom = f.read()
    os.makedirs(os.path.join(outdir, "samples"), exist_ok=True)
    os.makedirs(os.path.join(outdir, "waves"), exist_ok=True)

    rows = []
    for group, vg in VOICEGROUPS:
        for i in range(128):
            tone = read_tone(rom, vg + i * 12)
            kind = tone["kind"]
            ch = kind & 7
            if kind == 0 and tone["wav"] == 0:
                continue
            if kind & 0x80:
                # 鼓组：wav 指向一片 ToneData（每项 12 字节），按 key 索引
                base = tone["wav"]
                for k in range(DRUM_TABLE_MAX):
                    addr = base + k * 12
                    if addr + 12 > ROM_BASE + len(rom):
                        break
                    t2 = read_tone(rom, addr)
                    # 鼓组表条目只应是 DS 采样（kind 0x00 或带 FIX 位 0x08）
                    if ((t2["kind"] & 0xE0) not in (0, 0x08)
                            or (t2["kind"] & 7) != 0):
                        break
                    if not (ROM_BASE <= t2["wav"] < ROM_BASE + len(rom)):
                        break
                    name = "vg%s_voice%03d_drum%02d_%08X.wav" % (
                        group, i, k, t2["wav"])
                    export_sample(rom, t2["wav"],
                                  os.path.join(outdir, "samples", name),
                                  rows, group, "%d/drum%d" % (i, k),
                                  t2["kind"], t2["key"])
                continue
            if ch == 0:                         # DirectSound 采样
                if not (ROM_BASE <= tone["wav"] < ROM_BASE + len(rom)):
                    continue
                name = "vg%s_voice%03d_%08X.wav" % (group, i, tone["wav"])
                export_sample(rom, tone["wav"],
                              os.path.join(outdir, "samples", name),
                              rows, group, i, kind, tone["key"])
            elif ch == 3:                       # CGB3 波形表（16 字节）
                addr = tone["wav"]
                if not (ROM_BASE <= addr < ROM_BASE + len(rom)):
                    continue
                base = "vg%s_voice%03d_%08X" % (group, i, addr)
                export_wave_table(
                    rom, addr,
                    os.path.join(outdir, "waves", base + ".bin"),
                    os.path.join(outdir, "waves", base + ".wav"),
                    rows, group, i, tone["key"])
            # 方波（ch 1/2）与噪声（ch 4）不导出音频：
            # wav 字段分别是占空比 / NR43 参数，可由 m4a_emu.py 还原成声音。

    with open(os.path.join(outdir, "samples_manifest.csv"), "w",
              newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=MANIFEST_FIELDS)
        writer.writeheader()
        writer.writerows(rows)
    print("exported %d entries (%d wav samples)"
          % (len(rows), sum(1 for r in rows if r["file"].endswith(".wav"))))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
