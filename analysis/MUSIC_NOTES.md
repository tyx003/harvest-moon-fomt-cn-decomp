# 音乐/音频逆向笔记

## 一、reference 里有什么

**没有任何音乐相关的文档。** 但有两条可用线索：

**1. `lua/MFOMT.lua` 有完整的音频引擎符号表**

- `m4aSoundInit` / `m4aSoundMain` / `m4aSoundMode` / `m4aSoundVSync`
- `m4aSongNumStart` / `m4aSongNumStartOrChange` / `m4aSongNumStop`
- `SoundMain` / `SoundMainRAM` / `SoundInit` / `SampleFreqSet`
- `MusicPlayer_construct` / `_startSong` / `_stop` / `_fadeOut`
- `gMusicTrack0..4` / `gMusicPlayerInfo0..4`

**说明游戏用的是标准 M4A（Sappy）音频引擎。**

**2. `tools/functions.mary` 有音乐相关的脚本操作码**

| 操作码 | 函数 | 含义 |
|---|---|---|
| 0x019 | `playBgm(start, song)` | 设置 BGM |
| 0x01A | `stopBgm()` | 停止 |
| 0x01B | `playSong(start, song)` | 播放音效 |
| 0x01C | `stopAllSounds()` | 停止全部 |
| 0x01D | `stopBgmFaded()` | 淡出 |

## 二、已找到的数据

### 歌曲表 `0x0813BD34`（中文版）

共 **211 首**，每项 8 字节：

```
+00  u32  SongHeader 指针
+04  u32  恒为 0
```

### SongHeader 结构（已验证）

```c
struct SongHeader {
    u8  numTracks;        // 轨道数
    u8  numBlocks;        // 块数（本项目全是 0）
    u16 priority;         // 通常 0x800A
    u32 voicegroup;       // 音色组指针
    u32 tracks[numTracks];
};
```

歌曲 1 的实例：

```
hdr = 0x0829E678   tracks=5   prio=32778   voicegroup=0x0813AEA4
bytes: 05 00 0a 80 | a4 ae 13 08 | 80 de 29 08 | 54 df 29 08 | ...
       ^tracks ^prio   ^voicegroup  ^track[0]    ^track[1]
```

### voicegroup（音色组）

整个游戏只有 **2 个有效音色组**：

| 地址 | 用途 |
|---|---|
| `0x0813AEA4` | 绝大多数歌曲 |
| `0x0813B4A4` | 部分歌曲 |
| `0x40000000` | 歌曲 0 的无效占位 |

结构（12 字节/音色）：

```
00 3c 00 00 | d0 c3 13 08 | 33 00 ff 00
 ^type=0x00  ^baseMidiKey=60  ^采样数据指针
  (DirectSound)
```

### 数据区范围

```
header 范围: 0x0813C3CC - 0x082AD1E4
总大小:     1,510,936 字节（约 1.44 MB）
```

**这是 ROM 里最大的一块数据。**

### 轨道数据（M4A 标准事件流）

歌曲 1 的 track[0] 在 `0x0829DE80`：

```
bc 00 bb 36 bd 1f bf 54 be 37 d4 24 58 a8 ...
```

事件格式：

| 字节 | 含义 |
|---|---|
| 0x00-0x7F | 时长（VLQ，可多字节） |
| 0x90-0x9F | 音符 + 力度 |
| 0xBB | 设置 tempo（后跟 3 字节） |
| 0xBC-0xBF | 其他控制事件 |
| 0xC0-0xCF | 切换音色 |
| 0xD0-0xDF | 其它 |

## 三、能否让编辑器放音乐

### 方案 A：实现 M4A 播放器

需要：解析轨道事件流、解析 voicegroup（DirectSound 采样 + 方波 + 噪声 + 包络）、混音输出。

**估计 2000+ 行**，而且要处理 8 位压缩采样和循环点。

### 方案 B：转成 MIDI

```
时长      -> MIDI delta time
0x90-0x9F -> Note On/Off
0xBB      -> Set Tempo
0xC0      -> Program Change
包络/音量 -> CC7 / CC11
```

**估计 400-600 行**，但只能得到音符，音色还需要 voicegroup 导出成 SoundFont。

### 方案 C：只做目录

列出 211 首歌曲的元数据，配合场景标注用途。**几十行代码。**

## 四、还没解决的问题

**1. 歌曲 ID 的语义**

没找到歌曲名表。需要从场景加载、事件脚本里的 `playBgm` 参数反推。
但我直接扫脚本得到的参数不可靠（参数不一定压栈为常量，可能是 mem 变量）。

**2. 音效表在哪**

`playSong(0x01B)` 用的表可能和歌曲表不同，还没定位。

**3. 67 首 numTracks = 0**

211 首里有 67 首轨道数为 0，可能是占位或特殊条目。

## 五、建议

**先做方案 C（目录）**：

1. 数据已全部拿到，几十行就能列出所有歌曲
2. 配合场景可标注用途
3. 播放功能后续再加

如果一定要听，**方案 B** 是可行的下一步，但要额外做 voicegroup -> SoundFont。