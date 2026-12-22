#!/usr/bin/env python3
"""m4a_emu.py -- 从 HMCN（牧场物语：矿石镇的伙伴们 中文版）ROM 提取音乐。

这个工具不做“按乐谱重新合成”：它用 Unicorn（ARM 模拟器）直接执行 ROM 里
原版 M4A 声音驱动的机器码（即反编译工程 D:\\HMcnDecom\\github 里
src/m4a.c / src/m4a_1.s 编出来的那份），再把引擎自己算出来的样本抓下来。
DirectSound 部分是引擎逐位算出的混音结果；PSG 部分由本文件的寄存器级模型
（Psg 类）根据引擎写出的 NRxx 寄存器逐样本模拟。最后两者相加成 WAV。

────────────────────────────────────────────────────────────────────────
原理
────────────────────────────────────────────────────────────────────────
1. 内存图：ROM(8MB)、EWRAM(256KB)、IWRAM(32KB)、MMIO(1KB)、BIOS(16KB)。
   m4aSoundInit 会把 SoundMainRam 的代码复制到 IWRAM 0x03000000 执行。
2. 初始化：m4aSoundInit() -> 再调用 m4aSongNumStart(n) 开始一首歌。
3. 每帧（一个 VBlank，59.7275 Hz）调用：
       m4aSoundVSync()   推进 DMA 计数（每 pcm_dma_period 帧重启一次）
       m4aSoundMain()    推进轨道、做混音
   输出 13379 Hz，即每帧 224 个样本（pcm_samples_per_vblank）。
4. DirectSound：引擎把每个声道的混音结果写进 SoundInfo.pcm_buffer 的
   环形缓冲区（左 1584 字节 + 右 1584 字节，i8）。帧尾按 pcm_dma_counter
   算出本帧刚写入的偏移，读 224 个样本。按时间顺序拼起来即混音结果。
5. PSG：引擎写 NR10..NR52 寄存器，Psg 类模拟 4 个 GB 通道
   （方波 1/2、波形、噪声），按 13379 Hz 输出采样。
6. 两者相加，写 13379 Hz / 16bit / 立体声 WAV。

────────────────────────────────────────────────────────────────────────
用到的数据地址（HMCN 中文版；来自 cn_data_syms.s / m4a.h / gbaio.h）
────────────────────────────────────────────────────────────────────────
  gSongTable        0x0813BD34  211 × 8B  {u32 song; u16 ms; u16 me}
                               ms = 用哪个 MusicPlayer（本作 BGM=0，音效=3）
                               真实条目：1-37、101-193、197-210（144 首）
                               其余（0、38-100、194-196）track_count=0 是占位
  gMusicPlayerTable 0x0813BCF8  5 × 12B，每项 num_tracks=8（所以单曲 ≤8 轨）
  gSoundInfo        0x02000C80
      +0x04 pcm_dma_counter          +0x0A c15
      +0x0B pcm_dma_period           +0x0C max_lines
      +0x10 pcm_samples_per_vblank   +0x14 pcm_freq
      +0x350 pcm_buffer（左 1584B + 右 1584B）
      （注意：m4a.h 注释里的 0x360 是错的；按 m4a.s 的 struct_field
        逐项累加是 0x350。写错会读到全 0。）
  m4aSoundInit      0x080D1A0C
  m4aSongNumStart   0x080D1A90
  m4aSoundMain      0x080D1A84
  m4aSoundVSync     0x080D13B0

  M4A 引擎运行时会调用 BIOS 的 SWI（Div/Sqrt/CpuSet/CpuFastSet/IntrWait 等）。
  本文件把 ROM 代码区里所有 Thumb SWI（0xDFxx）替换成 NOP 并在原地址挂钩，
  自行实现这些 SWI（见 _on_swi）。ROM 文件本身不会被修改（改的是模拟器
  内存里的副本）。

────────────────────────────────────────────────────────────────────────
用法
────────────────────────────────────────────────────────────────────────
  python m4a_emu.py --list
  python m4a_emu.py --song 13 --out song013.wav
  python m4a_emu.py --song 13 --seconds 30 --out song013.wav
  python m4a_emu.py --extract 1-210 --out songs/
  python m4a_emu.py --extract 1-37,101-210 --out songs/ --resume --trim --manifest --jobs 6

  --rom      ROM 路径；省略时依次找 $HMCN_ROM、./HMCN.gba、脚本上两级的
             HMCN.gba（即 map_editor/tools/../../HMCN.gba）。
  --seconds  渲染时长（秒）；省略时按轨道循环点自动算整首
             （需要同目录的 hmcn_music.py）。
  --extract  批量导出到目录，文件名 songNNN.wav；自动跳过空条目。
  --resume   跳过已存在且完整的 WAV（断点续跑）。
  --trim     导出后裁掉尾部静音（阈值约 -60 dBFS，保留 0.25 秒尾巴）。
  --manifest 批量结束后写 <out>/manifest.csv（索引/指针/轨道/音色/时长…）。
  --jobs N   批量时用 N 个进程并行（默认 1）。
  --verbose  打印引擎每帧的信息（调试用，很啰嗦）。

依赖：Python 3.8+、numpy、unicorn（pip install unicorn）。同目录的
      hmcn_music.py 可选，用于自动时长、--list 与 manifest 的轨道解码；
      没有它也能用（时长回退 60 秒、manifest 里 voices/looped 留空）。

输出：13379 Hz、16-bit、小端、立体声 WAV。
"""

from __future__ import annotations

import argparse
import concurrent.futures
import csv
import math
import os
import struct
import sys
import time
import wave

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))

# 优先用当前环境里的 unicorn；本地开发时它也落在 tools/_pkg 下
try:
    import unicorn  # noqa: F401
except ImportError:
    sys.path.insert(0, os.path.join(HERE, "_pkg"))

try:
    from unicorn import (UC_ARCH_ARM, UC_HOOK_CODE, UC_HOOK_MEM_READ,
                         UC_HOOK_MEM_WRITE, UC_MODE_ARM, Uc)
    from unicorn.arm_const import (UC_ARM_REG_CPSR, UC_ARM_REG_LR,
                                   UC_ARM_REG_PC, UC_ARM_REG_R0, UC_ARM_REG_R1,
                                   UC_ARM_REG_R2, UC_ARM_REG_R3, UC_ARM_REG_SP)
except ImportError:
    sys.exit("m4a_emu.py 需要 unicorn：pip install unicorn\n"
             "（或把 unicorn 包放到 %s）" % os.path.join(HERE, "_pkg"))

# ── 地址与常量 ──────────────────────────────────────────────────────────
ROM_BASE = 0x08000000
EWRAM = 0x02000000
IWRAM = 0x03000000
MMIO = 0x04000000
BIOS = 0x00000000
ROM_SIZE = 0x00800000          # 8 MB

SOUND_INFO = 0x02000C80        # gSoundInfo（中文版地址）
SONG_TABLE = 0x0813BD34        # gSongTable
SONG_ENTRY_COUNT = 211         # 歌曲表条目数（0..210）

M4A_SOUND_INIT = 0x080D1A0C
M4A_SONG_NUM_START = 0x080D1A90
M4A_SOUND_MAIN = 0x080D1A84
M4A_SOUND_VSYNC = 0x080D13B0

# SoundInfo 字段偏移（按 include/asm/m4a.s 的 struct_field 相加）
SI_PCM_DMA_COUNTER = 0x04
SI_PCM_DMA_PERIOD = 0x0B
SI_PCM_SAMPLES_PER_VBLANK = 0x10
SI_PCM_BUFFER = 0x350          # 左声道 1584B，右声道 1584B（见下）
PCM_DMA_BUF_SIZE = 1584        # 单声道缓冲字节数

OUT_RATE = 13379               # SOUND_MODE_FREQ_13379
VBLANK_HZ = 59.7275            # LCD 刷新率
SPS = 224                      # 13379 / 59.7275 ≈ 224 样本/帧
PSG_CLOCK = 4194304.0           # PSG 时钟（GB APU 主频；旧脚本里的 4194304.0）
DUTY_TABLE = (0.125, 0.25, 0.5, 0.75)
PSG_SCALE = 110.0              # PSG 4bit 输出 → 16bit 的校准比例（见 README）

# PSG 寄存器写（MMIO 0x04000060..0x0400009F）
MMIO_PSG_BEGIN = MMIO + 0x60
MMIO_PSG_END = MMIO + 0x9F

# 调用引擎函数时的哨兵地址：IWRAM 顶上一小段，放一条 "b ." 自旋
SENTINEL = 0x03007FF0
STACK_TOP = 0x03007F00

# 尾部静音裁剪参数（约 -60 dBFS）
TRIM_THRESHOLD = 33
TRIM_KEEP_TAIL_S = 0.25
TRIM_SILENT_S = 0.1


# ═══════════════════════════════════════════════════════════════════════
# PSG（GB/GBA 的 4 个方波/波形/噪声通道）寄存器级模拟
# ═══════════════════════════════════════════════════════════════════════
class Psg:
    """PSG 4 通道模拟：方波 1、方波 2、波形、噪声。

    寄存器布局按本作反编译 include/gbaio.h（与常见 GB 文档的地址相差
    1 字节，以引擎实际写出的地址为准）：

        NR10 0x60, NR11 0x62, NR12 0x63, NR13 0x64, NR14 0x65
        NR21 0x68, NR22 0x69, NR23 0x6C, NR24 0x6D
        NR30 0x70, NR31 0x72, NR32 0x73, NR33 0x74, NR34 0x75
        NR41 0x78, NR42 0x79, NR43 0x7C, NR44 0x7D
        NR50 0x80, NR51 0x81, NR52 0x84, 波形 RAM 0x90..0x9F

    引擎（src/m4a_1.s 的 CgbSound）自己算包络/长度，然后按需写这些
    寄存器（包括重触发）；因此这里只需要按硬件语义把“触发后的声音”
    合成出来即可。
    """

    def __init__(self, rate=OUT_RATE):
        self.rate = rate
        self.cycles_per_sample = PSG_CLOCK / rate
        self.regs = [0] * 0x40      # 0x60..0x9F 的镜像
        self.wave = [0] * 16        # 波形 RAM 0x90..0x9F
        self.ch = [self._new_ch() for _ in range(4)]
        self.master = [0, 0]        # NR50 左右主音量 0..7
        self.pan = 0                # NR51 声像
        self.enabled = False        # NR52 bit7（总开关）

    @staticmethod
    def _new_ch():
        return {
            "on": False,            # 通道是否发声
            "freq": 0,              # 11-bit 频率值（低 8 位在 NRx3，高 3 位在 NRx4）
            "duty": 0,              # 方波占空比 0..3
            "timer": 0.0,           # 相位累加器（单位：CPU 周期）
            "phase": 0,             # 方波 8 相位位置
            "wave_pos": 0,          # 波形通道当前 4bit 采样位置 0..31
            "vol": 0,               # 包络当前音量 0..15
            "env_period": 0,        # 包络周期（NRx2 bits 0-2）
            "env_dir": 0,           # +1 或 -1
            "env_timer": 0.0,
            "length": 0,            # 剩余长度计数
            "len_enable": False,
            "len_timer": 0.0,
            "lfsr": 0x7FFF,         # 噪声 LFSR
        }

    # ── 寄存器写入 ────────────────────────────────────────────────────
    def write(self, offset, val):
        """写一个 PSG 寄存器（offset 相对 0x04000060）。"""
        val &= 0xFF
        if offset >= 0x30:                      # 波形 RAM 0x90..0x9F
            self.wave[(offset - 0x30) & 0x0F] = val
            return
        self.regs[offset] = val
        if offset == 0x24:                      # NR52
            self.enabled = bool(val & 0x80)
            if not self.enabled:
                for c in self.ch:
                    c["on"] = False
            return
        if offset == 0x20:                      # NR50
            self.master[0] = val & 7
            self.master[1] = (val >> 4) & 7
            return
        if offset == 0x21:                      # NR51
            self.pan = val
            return
        if offset == 0x05:                      # NR14（方波1 触发）
            c = self.ch[0]
            c["freq"] = self.regs[0x04] | ((val & 7) << 8)
            if val & 0x80:
                self._trigger_square(c, 0x02, 0x03, val)
        elif offset == 0x0D:                    # NR24（方波2 触发）
            c = self.ch[1]
            c["freq"] = self.regs[0x0C] | ((val & 7) << 8)
            if val & 0x80:
                self._trigger_square(c, 0x08, 0x09, val)
        elif offset == 0x15:                    # NR34（波形触发）
            c = self.ch[2]
            c["freq"] = self.regs[0x14] | ((val & 7) << 8)
            if val & 0x80:
                c["on"] = bool(self.regs[0x10] & 0x80)
                c["len_enable"] = bool(val & 0x40)
                c["length"] = 256 - self.regs[0x12]
                c["timer"] = 0.0
                c["wave_pos"] = 0
        elif offset == 0x1D:                    # NR44（噪声触发）
            c = self.ch[3]
            nr42 = self.regs[0x19]
            if val & 0x80:
                c["on"] = True
                c["freq"] = self.regs[0x1C]     # NR43 原样保存
                c["vol"] = (nr42 >> 4) & 0xF
                c["env_dir"] = 1 if (nr42 & 8) else -1
                c["env_period"] = nr42 & 7
                c["env_timer"] = 0.0
                c["len_enable"] = bool(val & 0x40)
                c["length"] = 64 - (self.regs[0x18] & 0x3F)
                c["len_timer"] = 0.0
                c["timer"] = 0.0
                c["lfsr"] = 0x7FFF

    def _trigger_square(self, c, duty_reg, env_reg, ctrl):
        """方波通道触发：从 NRx1/NRx2 取初值与包络参数。"""
        nrx1 = self.regs[duty_reg]
        nrx2 = self.regs[env_reg]
        c["on"] = True
        c["duty"] = (nrx1 >> 6) & 3
        c["vol"] = (nrx2 >> 4) & 0xF
        c["env_dir"] = 1 if (nrx2 & 8) else -1
        c["env_period"] = nrx2 & 7
        c["env_timer"] = 0.0
        c["len_enable"] = bool(ctrl & 0x40)
        c["length"] = 64 - (nrx1 & 0x3F)
        c["len_timer"] = 0.0
        c["timer"] = 0.0
        c["phase"] = 0

    # ── 合成 n 个样本（返回左右声道 float 数组） ───────────────────────
    def render(self, n):
        left = np.zeros(n)
        right = np.zeros(n)
        if not self.enabled:
            return left, right
        pan = self.pan
        for i in range(n):
            acc_l = 0.0
            acc_r = 0.0
            for ci in range(4):
                c = self.ch[ci]
                if not c["on"]:
                    continue
                cycles = self.cycles_per_sample
                if ci == 2:                     # 波形通道（32 个 4bit 采样）
                    if not (self.regs[0x10] & 0x80):   # DAC 关
                        c["on"] = False
                        continue
                    # 每个 nibble 持续 2*(2048-freq) 个 CPU 周期
                    step = 2.0 * max(1, 2048 - (c["freq"] & 0x7FF))
                    c["timer"] += cycles
                    while c["timer"] >= step:
                        c["timer"] -= step
                        c["wave_pos"] = (c["wave_pos"] + 1) & 31
                    byte = self.wave[c["wave_pos"] >> 1]
                    nib = (byte >> 4) if (c["wave_pos"] & 1) else (byte & 0xF)
                    vc = (self.regs[0x13] >> 5) & 3     # NR32 音量码
                    if vc == 0:
                        out = 0.0
                    else:
                        out = nib / 15.0 * 15.0 * (0, 1.0, 0.5, 0.25)[vc]
                elif ci == 3:                   # 噪声
                    nr43 = c["freq"]
                    divisor = (nr43 & 7) or 0.5
                    shift = (nr43 >> 4) & 0xF
                    clock = 524288.0 / divisor / (1 << (shift + 1))
                    step = PSG_CLOCK / clock
                    if step < 1:
                        step = 1
                    c["timer"] += cycles
                    while c["timer"] >= step:
                        c["timer"] -= step
                        fb = (c["lfsr"] ^ (c["lfsr"] >> 1)) & 1
                        c["lfsr"] = (c["lfsr"] >> 1) | (fb << 14)
                        if nr43 & 8:            # 7bit 模式
                            c["lfsr"] = ((c["lfsr"] & ~0x40)
                                         | (((c["lfsr"] >> 6) & 1) << 6))
                    out = float(c["vol"]) if (c["lfsr"] & 1) == 0 else -float(c["vol"])
                else:                           # 方波
                    step = 4.0 * max(1, 2048 - (c["freq"] & 0x7FF))
                    c["timer"] += cycles
                    while c["timer"] >= step:
                        c["timer"] -= step
                        c["phase"] = (c["phase"] + 1) & 7
                    out = (float(c["vol"])
                           if (c["phase"] / 8.0) < DUTY_TABLE[c["duty"]]
                           else -float(c["vol"]))
                # 包络：每 env_period/64 秒走一步
                if c["env_period"]:
                    c["env_timer"] += cycles
                    limit = PSG_CLOCK / 64.0 * c["env_period"]
                    while c["env_timer"] >= limit:
                        c["env_timer"] -= limit
                        c["vol"] = max(0, min(15, c["vol"] + c["env_dir"]))
                # 长度计数：每 1/256 秒走一步
                if c["len_enable"]:
                    c["len_timer"] += cycles
                    limit = PSG_CLOCK / 256.0
                    while c["len_timer"] >= limit:
                        c["len_timer"] -= limit
                        c["length"] -= 1
                        if c["length"] <= 0:
                            c["on"] = False
                if pan & (1 << ci):
                    acc_l += out
                if pan & (1 << (ci + 4)):
                    acc_r += out
            left[i] = acc_l
            right[i] = acc_r
        left *= (self.master[0] + 1)
        right *= (self.master[1] + 1)
        return left, right


# ═══════════════════════════════════════════════════════════════════════
# 最小 GBA 模拟环境（Unicorn）
# ═══════════════════════════════════════════════════════════════════════
class Gba:
    """只够跑 M4A 引擎的 GBA 环境：内存映射 + MMIO 打桩 + BIOS SWI。"""

    def __init__(self, rom_path, rate=OUT_RATE):
        with open(rom_path, "rb") as f:
            rom = f.read()
        if len(rom) < ROM_SIZE:
            raise SystemExit("ROM 太小：%d 字节（期望 8 MB 的 HMCN.gba）" % len(rom))
        self.rom = rom
        uc = self.uc = Uc(UC_ARCH_ARM, UC_MODE_ARM)

        # 内存图（GBA 的地址空间）
        uc.mem_map(ROM_BASE, ROM_SIZE)
        uc.mem_write(ROM_BASE, rom)
        uc.mem_map(EWRAM, 0x40000)
        uc.mem_map(IWRAM, 0x8000)
        uc.mem_map(MMIO, 0x400)
        uc.mem_map(BIOS, 0x4000)

        self.psg = Psg(rate)

        # MMIO 读：只对 REG_VCOUNT (0x04000006) 打桩（详见 _on_read）
        uc.hook_add(UC_HOOK_MEM_READ, self._on_read,
                    begin=MMIO, end=MMIO + 0x3FF)
        # MMIO 写：PSG 寄存器（0x060..0x09F）送给 Psg 模型
        uc.hook_add(UC_HOOK_MEM_WRITE, self._on_mmio_write,
                    begin=MMIO_PSG_BEGIN, end=MMIO_PSG_END)

        # 处理 SWI：把 ROM 代码区里所有 Thumb SWI (0xDFxx) 在“模拟器内存”里
        # 换成 NOP，并在原地址挂钩执行语义。ROM 文件本身不改。
        # （为什么不用 Unicorn 的中断钩子：SWI 异常会把 CPU 切到 SVC 模式，
        #   栈寄存器也跟着换掉，恢复起来很麻烦。）
        self.swi_map = {}
        code_end = min(0x0E4E80, len(rom))     # 本作代码段在 0x080E4E80 之前
        for off in range(0, code_end, 2):
            hw = struct.unpack_from("<H", rom, off)[0]
            if (hw & 0xFF00) == 0xDF00:
                addr = ROM_BASE + off
                self.swi_map[addr] = hw & 0xFF
                uc.mem_write(addr, struct.pack("<H", 0x46C0))  # mov r8,r8 (NOP)
                uc.hook_add(UC_HOOK_CODE, self._on_swi, begin=addr, end=addr)

        # 哨兵：C 函数返回地址指向 SENTINEL，那里放一条 "b ." 自旋
        uc.mem_write(SENTINEL, struct.pack("<H", 0xE7FE))

    # ── MMIO 钩子 ─────────────────────────────────────────────────────
    def _on_read(self, uc, access, address, size, value, user_data):
        # REG_VCOUNT：默认返回 0。
        #  · SoundMain 用 VCOUNT 判断 max_lines（返回 0 时比较值 228 < 308，
        #    混音循环会正常跑完）。
        #  · m4aSoundInit -> SampleFreqSet 里有两个自旋循环，必须一进一出：
        #        ldrb r0,[r1]; cmp r0,#159; beq  (等 != 159)
        #        ldrb r0,[r1]; cmp r0,#159; bne  (等 == 159)
        #    第二条读（PC=0x080D1F70）返回 159，其余返回 0。
        if address == MMIO + 6 and size == 1:
            pc = uc.reg_read(UC_ARM_REG_PC)
            val = 159 if pc == 0x080D1F70 else 0
            uc.mem_write(MMIO + 6, bytes([val]))

    def _on_mmio_write(self, uc, access, address, size, value, user_data):
        # 引擎可能写 8/16 位；逐字节喂给 Psg（offset 相对 0x04000060）
        off = address - MMIO_PSG_BEGIN
        for i in range(size):
            self.psg.write(off + i, (value >> (8 * i)) & 0xFF)

    # ── SWI 语义 ──────────────────────────────────────────────────────
    def _on_swi(self, uc, address, size, user_data):
        """执行一个被替换成 NOP 的 Thumb SWI。"""
        num = self.swi_map.get(address, 0x1E)
        r0 = uc.reg_read(UC_ARM_REG_R0)
        r1 = uc.reg_read(UC_ARM_REG_R1)
        r2 = uc.reg_read(UC_ARM_REG_R2)
        if num in (0x06, 0x07):                 # Div / DivArm（有符号除法）
            if num == 0x07:
                r0, r1 = r1, r0
            a = struct.unpack("<i", struct.pack("<I", r0))[0]
            b = struct.unpack("<i", struct.pack("<I", r1))[0]
            q, rem = (0, 0) if b == 0 else (int(a / b), a - int(a / b) * b)
            uc.reg_write(UC_ARM_REG_R0, q & 0xFFFFFFFF)
            uc.reg_write(UC_ARM_REG_R1, rem & 0xFFFFFFFF)
            uc.reg_write(UC_ARM_REG_R2, abs(a) & 0xFFFFFFFF)
            uc.reg_write(UC_ARM_REG_R3, abs(b) & 0xFFFFFFFF)
        elif num == 0x08:                       # Sqrt
            uc.reg_write(UC_ARM_REG_R0, int(math.isqrt(r0)) & 0xFFFFFFFF)
        elif num == 0x0A:                       # ArcTan2
            x = struct.unpack("<i", struct.pack("<I", r0))[0]
            y = struct.unpack("<i", struct.pack("<I", r1))[0]
            val = int(round(math.atan2(y, x) / (2 * math.pi) * 0x10000))
            uc.reg_write(UC_ARM_REG_R0, val & 0xFFFF)
        elif num in (0x04, 0x05):               # IntrWait / VBlankIntrWait
            pass                                # 单帧调用模型里直接返回
        elif num == 0x0B:                       # CpuSet（块拷贝/填充）
            count = r2 & 0x1FFFFF
            fixed = bool(r2 & 0x01000000)       # CPUSET_SRC_FIXED（源固定）
            esize = 4 if (r2 & 0x04000000) else 2   # CPUSET_32BIT
            if fixed:
                uc.mem_write(r1, self.read(r0, esize) * count)
            else:
                uc.mem_write(r1, self.read(r0, count * esize))
        elif num == 0x0C:                       # CpuFastSet（按 8 字对齐拷贝/填充）
            count = ((r2 & 0x1FFFFF) + 7) & ~7
            fixed = bool(r2 & 0x01000000)
            if fixed:
                uc.mem_write(r1, self.read(r0, 4) * count)
            else:
                uc.mem_write(r1, self.read(r0, count * 4))
        # 其余 SWI 忽略

    # ── 调用引擎函数 ──────────────────────────────────────────────────
    def call(self, addr, *args):
        """以 Thumb 方式调用 ROM 函数；参数放 r0..r3，返回即停。"""
        uc = self.uc
        regs = (UC_ARM_REG_R0, UC_ARM_REG_R1, UC_ARM_REG_R2, UC_ARM_REG_R3)
        for reg, val in zip(regs, args[:4]):
            uc.reg_write(reg, val)
        uc.reg_write(UC_ARM_REG_SP, STACK_TOP)     # 栈顶：IWRAM 0x03007F00
        uc.reg_write(UC_ARM_REG_LR, SENTINEL)
        cpsr = uc.reg_read(UC_ARM_REG_CPSR)
        uc.reg_write(UC_ARM_REG_CPSR, cpsr | 0x20)  # Thumb 状态位
        uc.emu_start(addr | 1, SENTINEL, timeout=0, count=20_000_000)

    # ── 内存读取小工具 ────────────────────────────────────────────────
    def read(self, addr, n):
        return bytes(self.uc.mem_read(addr, n))

    def u8(self, addr):
        return self.uc.mem_read(addr, 1)[0]

    def u32(self, addr):
        return struct.unpack("<I", self.uc.mem_read(addr, 4))[0]


# ═══════════════════════════════════════════════════════════════════════
# ROM 里与歌曲有关的小工具（不依赖 hmcn_music）
# ═══════════════════════════════════════════════════════════════════════
def song_ptr(data, index):
    """取 gSongTable[index].song 指针；越界返回 0。"""
    off = SONG_TABLE - ROM_BASE + index * 8
    if off < 0 or off + 4 > len(data):
        return 0
    return struct.unpack_from("<I", data, off)[0]


def song_is_real(data, index):
    """该条目是否是一首真实歌曲（song 指针合法且 track_count > 0）。"""
    ptr = song_ptr(data, index)
    if not (ROM_BASE <= ptr < ROM_BASE + len(data)):
        return False
    return data[ptr - ROM_BASE] > 0


def parse_range(text):
    """解析 "1-3,5,7-9" 这种范围写法。"""
    out = []
    for part in text.split(","):
        part = part.strip()
        if not part:
            continue
        if "-" in part:
            a, b = part.split("-", 1)
            out.extend(range(int(a), int(b) + 1))
        else:
            out.append(int(part))
    return out


# ═══════════════════════════════════════════════════════════════════════
# 可选依赖：hmcn_music.py（解码器）
# ═══════════════════════════════════════════════════════════════════════
def load_decoder():
    """尝试导入同目录的 hmcn_music；没有就返回 None。"""
    try:
        import hmcn_music
        return hmcn_music
    except Exception:                            # noqa: BLE001
        return None


def song_duration(rom_path, song, hm=None):
    """按轨道字节码的循环点，算整首时长（秒）。失败返回 None。"""
    if hm is None:
        hm = load_decoder()
    if hm is None:
        return None
    try:
        rom = hm.Rom(rom_path)
    except Exception:                            # noqa: BLE001
        return None
    ptr = song_ptr(rom.data, song)
    if not (ROM_BASE <= ptr < ROM_BASE + len(rom.data)) or rom.u8(ptr) == 0:
        return None
    parts = [rom.u32(ptr + 8 + 4 * i) for i in range(rom.u8(ptr))]
    tempos = {}
    ends = []
    for part in parts:
        try:
            _notes, tev, _ls, le = hm.decode_part(rom, part)
        except Exception:                        # noqa: BLE001
            continue
        for tick, val in tev:
            tempos.setdefault(tick, val)
        if le:
            ends.append(le)
    if not ends:
        return None                              # 没有循环点（音效）
    marks = sorted(tempos.items()) or [(0, 120)]

    def tick_to_sec(tick):
        sec = 0.0
        cur = 0
        tempo = marks[0][1]
        for t, v in marks:
            if t >= tick:
                break
            sec += (t - cur) / (hm.VBLANK_HZ * 2 * tempo / 150.0)
            cur = t
            tempo = v
        sec += (tick - cur) / (hm.VBLANK_HZ * 2 * tempo / 150.0)
        return sec

    return tick_to_sec(max(ends))


# ═══════════════════════════════════════════════════════════════════════
# WAV 工具
# ═══════════════════════════════════════════════════════════════════════
def wav_complete(path):
    """已存在的 WAV 是否是完整的 13379 Hz / 16bit / 立体声输出（--resume 用）。"""
    try:
        with wave.open(path, "rb") as w:
            return (w.getnchannels() == 2 and w.getsampwidth() == 2
                    and w.getframerate() == OUT_RATE and w.getnframes() > 0)
    except (OSError, EOFError, wave.Error):
        return False


def trim_trailing_silence(path, threshold=TRIM_THRESHOLD,
                          keep_tail_s=TRIM_KEEP_TAIL_S, silent_s=TRIM_SILENT_S):
    """裁掉 WAV 尾部静音（原地覆写）。返回 (裁前帧数, 裁后帧数)。

    找到左右声道里最后一个 |sample| > threshold 的位置，保留其后
    keep_tail_s 秒；整首静音时保留 silent_s 秒。重复执行不会继续缩短。
    """
    with wave.open(path, "rb") as w:
        channels = w.getnchannels()
        sampwidth = w.getsampwidth()
        rate = w.getframerate()
        nframes = w.getnframes()
        raw = w.readframes(nframes)
    if sampwidth != 2:
        raise ValueError("只支持 16-bit WAV，实际 %d-bit" % (sampwidth * 8))
    data = np.frombuffer(raw, dtype="<i2").reshape(-1, channels)
    if nframes:
        loud = np.flatnonzero(np.abs(data).max(axis=1) > threshold)
    else:
        loud = np.empty(0, dtype=np.int64)
    if len(loud):
        keep = min(nframes, int(loud[-1]) + 1 + int(round(keep_tail_s * rate)))
    else:
        keep = min(nframes, int(round(silent_s * rate)))
    if keep != nframes:
        with wave.open(path, "wb") as w:
            w.setnchannels(channels)
            w.setsampwidth(2)
            w.setframerate(rate)
            w.writeframes(data[:keep].astype("<i2").tobytes())
    return nframes, keep


# ═══════════════════════════════════════════════════════════════════════
# 渲染一首歌
# ═══════════════════════════════════════════════════════════════════════
def render_song(rom_path, song, out_path, seconds=None, verbose=False):
    """跑真实引擎渲染一首歌，写出 WAV。返回信息 dict。

    seconds=None 时用 song_duration() 自动算；算不出来（音效/没有循环点）
    就渲染 60 秒。输出 WAV 为 13379 Hz / 16-bit / 立体声。
    """
    if seconds is None:
        seconds = song_duration(rom_path, song) or 60.0

    g = Gba(rom_path)
    g.call(M4A_SOUND_INIT)
    if verbose:
        print("sound init: pcm_samples_per_vblank=%d dma_period=%d freq=%d "
              "maxchans=%d masvol=%d"
              % (g.u32(SOUND_INFO + SI_PCM_SAMPLES_PER_VBLANK),
                 g.u8(SOUND_INFO + SI_PCM_DMA_PERIOD),
                 g.u8(SOUND_INFO + 0x08),
                 g.u8(SOUND_INFO + 0x06),
                 g.u8(SOUND_INFO + 0x07)))
    g.call(M4A_SONG_NUM_START, song)

    # 每帧参数（在 init 之后读；本作是 224 样本/帧、dma_period=7）
    sps = g.u32(SOUND_INFO + SI_PCM_SAMPLES_PER_VBLANK)
    period = g.u8(SOUND_INFO + SI_PCM_DMA_PERIOD)
    frames = int(seconds * VBLANK_HZ)
    if sps != SPS:
        print("warning: pcm_samples_per_vblank=%d（预期 %d），输出音高可能不对"
              % (sps, SPS), file=sys.stderr)

    out_l = bytearray()
    out_r = bytearray()
    buf = SOUND_INFO + SI_PCM_BUFFER
    for frame in range(frames):
        g.call(M4A_SOUND_VSYNC)
        g.call(M4A_SOUND_MAIN)
        # 本帧 SoundMain 写入的偏移（SoundMain 的 r5 计算方式）：
        #   counter = pcm_dma_counter；counter>1 时 offset=(period-(counter-1))*sps
        counter = g.u8(SOUND_INFO + SI_PCM_DMA_COUNTER)
        offset = ((period - (counter - 1)) * sps) if counter > 1 else 0
        # DirectSound：引擎混好的 i8 样本 ×256 还原到 16-bit
        dl = (np.frombuffer(g.read(buf + offset, sps), dtype=np.int8)
              .astype(np.float64) * 256.0)
        dr = (np.frombuffer(g.read(buf + PCM_DMA_BUF_SIZE + offset, sps),
                            dtype=np.int8).astype(np.float64) * 256.0)
        # PSG：引擎这一帧写出的 NRxx 寄存器 -> Psg 模型合成 224 个样本
        pl, pr = g.psg.render(sps)
        out_l.extend((dl + pl * PSG_SCALE).astype(np.int16)
                     .clip(-32768, 32767).tobytes())
        out_r.extend((dr + pr * PSG_SCALE).astype(np.int16)
                     .clip(-32768, 32767).tobytes())
        if verbose and frame % 60 == 0:
            print("  frame %d counter=%d offset=%d" % (frame, counter, offset))

    # 交错成 16-bit 立体声
    lv, rv = out_l, out_r
    out = bytearray()
    for i in range(0, min(len(lv), len(rv)), 2):
        out += lv[i:i + 2]
        out += rv[i:i + 2]

    # 先写 .tmp 再原子改名：中途被杀也不会留下半截 WAV 被 --resume 误认
    tmp_path = out_path + ".tmp"
    with wave.open(tmp_path, "wb") as w:
        w.setnchannels(2)
        w.setsampwidth(2)
        w.setframerate(OUT_RATE)
        w.writeframes(out)
    os.replace(tmp_path, out_path)

    return {"song": song, "out": out_path, "frames": frames,
            "seconds": len(out_l) / 2.0 / OUT_RATE}


def _render_job(job):
    """批量渲染的工作函数（ProcessPoolExecutor 用，必须是模块级函数）。"""
    rom_path, song, out_path, seconds, trim, verbose = job
    try:
        info = render_song(rom_path, song, out_path, seconds=seconds,
                           verbose=verbose)
        trimmed = 0
        if trim:
            before, after = trim_trailing_silence(out_path)
            trimmed = before - after
        return song, None, info, trimmed
    except Exception as exc:                     # noqa: BLE001
        return song, "%s: %s" % (type(exc).__name__, exc), None, 0


# ═══════════════════════════════════════════════════════════════════════
# manifest（与 build_songs_manifest.py 相同的字段）
# ═══════════════════════════════════════════════════════════════════════
MANIFEST_FIELDS = ["index", "song_ptr", "tracks", "voices", "duration_s",
                   "frames", "bytes", "file", "looped"]


def _decode_meta(hm, rom, index):
    """解码一首歌的 tracks/voices/looped；hm 不可用或解码失败时留空。"""
    meta = {"tracks": "", "voices": "", "looped": ""}
    ptr = song_ptr(rom.data, index)
    if not (ROM_BASE <= ptr < ROM_BASE + len(rom.data)):
        return meta
    tracks = rom.u8(ptr)
    meta["tracks"] = tracks
    if hm is None or tracks == 0:
        return meta
    voices = set()
    looped = False
    try:
        for i in range(tracks):
            part = rom.u32(ptr + 8 + 4 * i)
            notes, _tempos, _ls, le = hm.decode_part(rom, part)
            voices.update(n.voice for n in notes)
            if le and le > 0:
                looped = True
    except Exception:                            # noqa: BLE001
        return meta
    meta["voices"] = ";".join(str(v) for v in sorted(voices))
    meta["looped"] = 1 if looped else 0
    return meta


def write_manifest(rom_path, songs_dir, indices):
    """给已渲染的 songs_dir 写 manifest.csv（覆盖）。返回 (路径, 行数)。"""
    with open(rom_path, "rb") as f:
        data = f.read()
    hm = load_decoder()
    rom = hm.Rom(rom_path) if hm is not None else None
    rows = []
    for index in sorted(indices):
        name = "song%03d.wav" % index
        path = os.path.join(songs_dir, name)
        if not os.path.isfile(path):
            continue
        meta = _decode_meta(hm, rom, index) if rom is not None else \
            {"tracks": "", "voices": "", "looped": ""}
        with wave.open(path, "rb") as w:
            frames = w.getnframes()
            rate = w.getframerate()
        rows.append({
            "index": index,
            "song_ptr": "0x%08X" % song_ptr(data, index),
            "tracks": meta["tracks"],
            "voices": meta["voices"],
            "duration_s": "%.3f" % (frames / rate),
            "frames": frames,
            "bytes": os.path.getsize(path),
            "file": name,
            "looped": meta["looped"],
        })
    out_path = os.path.join(songs_dir, "manifest.csv")
    with open(out_path, "w", newline="", encoding="utf-8") as f:
        wr = csv.DictWriter(f, fieldnames=MANIFEST_FIELDS)
        wr.writeheader()
        wr.writerows(rows)
    return out_path, len(rows)


# ═══════════════════════════════════════════════════════════════════════
# 命令行
# ═══════════════════════════════════════════════════════════════════════
def find_rom(arg):
    """确定 ROM 路径：--rom > $HMCN_ROM > ./HMCN.gba > 脚本上两级。"""
    if arg:
        return arg
    candidates = [os.environ.get("HMCN_ROM"),
                  os.path.join(os.getcwd(), "HMCN.gba"),
                  os.path.abspath(os.path.join(HERE, "..", "..", "HMCN.gba"))]
    for path in candidates:
        if path and os.path.isfile(path):
            return path
    return "HMCN.gba"


def cmd_list(rom_path):
    """--list：列出歌曲表（索引/轨道/音色/时长/循环/指针）。"""
    data = open(rom_path, "rb").read()
    hm = load_decoder()
    rom = hm.Rom(rom_path) if hm is not None else None
    print("idx  tracks  loop  dur_s   voices                       song_ptr")
    for i in range(SONG_ENTRY_COUNT):
        if not song_is_real(data, i):
            continue
        meta = _decode_meta(hm, rom, i)
        dur = song_duration(rom_path, i, hm)
        print("%3d  %6s  %4s  %7s  %-26s 0x%08X"
              % (i, meta["tracks"], meta["looped"],
                 "%.2f" % dur if dur is not None else "-",
                 meta["voices"] or "-", song_ptr(data, i)))


def cmd_extract(args, rom_path):
    """--extract：批量渲染到目录。返回 0/1。"""
    data = open(rom_path, "rb").read()
    out_dir = args.out or "music_out"
    os.makedirs(out_dir, exist_ok=True)
    jobs = []
    skipped = 0
    for i in parse_range(args.extract):
        if not song_is_real(data, i):
            print("song %3d: skip (empty entry)" % i)
            skipped += 1
            continue
        out = os.path.join(out_dir, "song%03d.wav" % i)
        if args.resume and wav_complete(out):
            print("song %3d: skip (exists, complete)" % i)
            skipped += 1
            continue
        jobs.append((rom_path, i, out, args.seconds, args.trim, args.verbose))
    if not jobs:
        print("nothing to render")
    else:
        t0 = time.time()
        errors = 0
        done = 0
        if args.jobs > 1:
            with concurrent.futures.ProcessPoolExecutor(max_workers=args.jobs) as pool:
                futures = [pool.submit(_render_job, job) for job in jobs]
                for fut in concurrent.futures.as_completed(futures):
                    song, err, info, trimmed = fut.result()
                    done += 1
                    if err:
                        errors += 1
                        print("song %3d: ERROR %s" % (song, err))
                    else:
                        print("song %3d: %.2f s%s  [%d/%d]"
                              % (song, info["seconds"],
                                 (" (trimmed -%.2f s)" % (trimmed / OUT_RATE))
                                 if trimmed else "", done, len(jobs)))
        else:
            for job in jobs:
                song, err, info, trimmed = _render_job(job)
                done += 1
                if err:
                    errors += 1
                    print("song %3d: ERROR %s" % (song, err))
                else:
                    print("song %3d: %.2f s%s  [%d/%d]"
                          % (song, info["seconds"],
                             (" (trimmed -%.2f s)" % (trimmed / OUT_RATE))
                             if trimmed else "", done, len(jobs)))
        print("done %d songs in %.1f s, errors=%d, skipped=%d"
              % (len(jobs), time.time() - t0, errors, skipped))
        if args.manifest:
            out_path, n = write_manifest(rom_path, out_dir, parse_range(args.extract))
            print("manifest: %s (%d rows)" % (out_path, n))
        if errors:
            return 1
    if args.manifest and not jobs:
        out_path, n = write_manifest(rom_path, out_dir, parse_range(args.extract))
        print("manifest: %s (%d rows)" % (out_path, n))
    return 0


def main(argv=None):
    p = argparse.ArgumentParser(
        prog="m4a_emu.py",
        description="用真实 M4A 引擎从 HMCN ROM 提取音乐（WAV）。",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="示例：\n"
               "  python m4a_emu.py --list\n"
               "  python m4a_emu.py --song 13 --out song013.wav\n"
               "  python m4a_emu.py --extract 1-210 --out songs/\n"
               "  python m4a_emu.py --extract 1-37,101-210 --out songs/ --resume --trim --manifest --jobs 6\n"
               "详见 docs/MUSIC_IMPORT.md 与 docs/music/README.md")
    p.add_argument("--rom", default=None,
                   help="HMCN.gba 路径（默认 $HMCN_ROM / ./HMCN.gba / 脚本上两级）")
    p.add_argument("--list", action="store_true", help="列出歌曲表")
    p.add_argument("--song", type=int, metavar="N", help="导出单首（需 --out 文件）")
    p.add_argument("--extract", metavar="RANGE",
                   help='批量导出到目录，如 "1-210" 或 "1-37,101-210"')
    p.add_argument("--seconds", type=float, default=None,
                   help="渲染秒数；省略时按循环点算整首（无循环点则 60 秒）")
    p.add_argument("--out", default=None,
                   help="--song 时为输出文件；--extract 时为输出目录")
    p.add_argument("--resume", action="store_true",
                   help="批量时跳过已存在且完整的 songNNN.wav")
    p.add_argument("--trim", action="store_true", help="导出后裁掉尾部静音")
    p.add_argument("--manifest", action="store_true",
                   help="批量结束后写 manifest.csv")
    p.add_argument("--jobs", type=int, default=1,
                   help="批量时并行进程数（默认 1）")
    p.add_argument("--verbose", action="store_true", help="打印每帧调试信息")
    args = p.parse_args(argv)

    rom_path = find_rom(args.rom)
    if not os.path.isfile(rom_path):
        p.error("找不到 ROM：%s（用 --rom 指定 HMCN.gba，约 8 MB）" % rom_path)

    if args.list:
        cmd_list(rom_path)
        return 0
    if args.extract:
        return cmd_extract(args, rom_path)
    if args.song is not None:
        if not args.out:
            p.error("--song 需要 --out 文件名")
        if not song_is_real(open(rom_path, "rb").read(), args.song):
            print("song %d: 空条目 / 无效索引" % args.song, file=sys.stderr)
            return 1
        info = render_song(rom_path, args.song, args.out,
                           seconds=args.seconds, verbose=args.verbose)
        if args.trim:
            trim_trailing_silence(args.out)
        print("wrote %s  (%.2f s)" % (args.out, info["seconds"]))
        return 0
    p.error("需要 --list、--song N --out FILE，或 --extract RANGE --out DIR")
    return 2


if __name__ == "__main__":
    raise SystemExit(main())
