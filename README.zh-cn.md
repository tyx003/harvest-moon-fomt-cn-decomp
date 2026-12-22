# HMcn — 牧场物语：矿石镇的伙伴们（中文版）匹配重建

[English](README.md) | **简体中文**

用 agbcc 编译 C/C++ 源码 + 逐段原始字节，产出与发行 ROM **SHA1 完全一致**的镜像。

使用版本：贴吧 2013 完美汉化版（矿石镇有爱小组）
SHA1：`12671948b0aafa155237973fc709fc21348c07c7`
该版本以日版（JP）为蓝本，代码区与日版高度相似。

参考 [StanHash/fomt](https://github.com/StanHash/fomt) 与美版完整反编译工程
**[harvest-moon-fomt-decomp](https://github.com/Cyphco/harvest-moon-fomt-decomp)**（3,839/3,839 函数匹配）。

DeepSeek 迁移/应用修正代码，或有缺陷。

## 构建与验证

仓库包含源码、固定工具链输入和 Python 构建驱动；原版 ROM 需自备。

| 需要 | 位置 |
|---|---|
| Python 3.12+ | `PATH` |
| Arm GNU Toolchain 15.2.Rel1（`arm-none-eabi-as/ld/objcopy/cpp` 与 `cc1`） | `PATH` 或 `ARM_GNU_BIN` |
| agbcc / old_agbcc / agbcp 与头文件/支持树 | `toolchain/`（构建启动时按 `SHA256SUMS` 校验） |
| **中文版原版 ROM** | `recon/fomt_cn/rom/HMCN_original.gba`（需自备，不在仓库） |

```bash
cd recon/fomt_cn
python build.py check      # 校验 Python、工具链输入与 ROM
python build.py compare    # 全量构建并比对；期望输出: hmcn.gba: OK
python build.py clean      # 清理构建产物
python build.py warnings   # 只读扫描编译 warning，输出 build/warnings.json
python build.py warnings --check  # CI 用：对未登记的 warning 返回非零
```

ROM 是**构建输入**——assets 里 2,296 条 `.incbin`（约 7.45 MB，
占整颗 ROM 88.8%）都从它取材；
SHA1 不符会在开始编译前直接失败。

> 备注：如果比对对象是不同于本项目的构建版本，只有在其同样基于日版（JP）时，
> 才建议对代码区做归一化比对；代码区域可能较接近，但不保证通过微调源码/填充区
> 即可达成 `match`。

## 待办

1. 仍有 8 个源码使用 asm 内嵌调用特定寄存器
2. 对其余中文版适配

## 提取工具

两套提取工具位于 [`tools/ExtractTools/`](tools/ExtractTools/) 和 [`tools/ExtractVoice/`](tools/ExtractVoice/)。它们读取原版中文 ROM，不修改 ROM，也不被 `build.py` 使用。

- 在仓库根目录运行，并显式传入 ROM：
  `--rom recon/fomt_cn/rom/HMCN_original.gba`（或设置 `HMCN_ROM`）。
- 用 `--out <dir>` 指定输出目录；默认目录相对于当前工作目录。
- 大多数工具只需要 Python 3.8+。`extract_maps.py`、`extract_sprites.py`、
  `hmcn_music.py` 和 `m4a_emu.py` 需要 `numpy`；`m4a_emu.py` 还需要
  `unicorn`。缺少依赖时可用 `python -m pip install numpy unicorn` 安装。
- 部分可选的字形/名称映射表不在本仓库中；缺少这些表时，结构数据仍可导出，
  但中文文本和名字可能退化为 `?` 或数字 ID。

| 工具 | 用途 / 输出 |
|---|---|
| `ExtractTools/extract_items.py` | 工具、食物、文章和产品表及名称/描述 → `items.json`、`items.txt` |
| `ExtractTools/extract_scripts.py` | 事件脚本 RIFF 容器、反汇编和文本 → `manifest.json`、`all.txt`；`--json` 额外写 `scripts.json`，`--raw` 额外写原始容器 |
| `ExtractTools/extract_actors.py` | 角色名和脚本使用统计 → `actors.json`、`actors.txt`、`actors.csv`（依赖 `extract_scripts.py`） |
| `ExtractTools/extract_maps.py` | 地图表、解压后的图块/调色板/图层和 PNG 预览 → `maps.json`、`mapNN*.png`；选项 `--maps`、`--layers`、`--raw` |
| `ExtractTools/extract_pieces.py` | 地图零件表 `gPieceTable` → `pieces.json`、`pieces.txt` |
| `ExtractTools/extract_schedules.py` | 角色日程 → `schedules.json`、`schedules.txt` |
| `ExtractTools/extract_sprites.py` | 立绘、物品、角色和小组件 → `manifest.json`、`viewer.html`、帧 PNG 和动画 JSON；选项 `--banks`、`--no-viewer` |
| `ExtractVoice/extract_samples.py` | DirectSound 采样、CGB 波形表、试听和清单 → `samples/*.wav`、`waves/*.bin`、`waves/*.wav`、`samples_manifest.csv` |
| `ExtractVoice/hmcn_music.py` | 独立的 M4A 歌曲渲染器 → `songNNN.wav`；选项 `--list`、`--extract`、`--seconds`、`--out` |
| `ExtractVoice/m4a_emu.py` | 用 Unicorn 模拟运行原版 M4A 引擎 → 13379 Hz、16-bit 立体声 WAV；选项 `--list`、`--song N --out FILE`、`--extract RANGE`、`--resume`、`--trim`、`--manifest`、`--jobs N` |

```bash
# 按需安装依赖：
python -m pip install numpy unicorn

# 数据提取
python tools/ExtractTools/extract_items.py --rom recon/fomt_cn/rom/HMCN_original.gba --out out/items
python tools/ExtractTools/extract_scripts.py --rom recon/fomt_cn/rom/HMCN_original.gba --out out/scripts --ids 1-10 --raw
python tools/ExtractTools/extract_maps.py --rom recon/fomt_cn/rom/HMCN_original.gba --out out/maps --maps 0-65 --layers --raw
python tools/ExtractTools/extract_sprites.py --rom recon/fomt_cn/rom/HMCN_original.gba --out out/sprites --banks 0-2

# 音频提取
python tools/ExtractVoice/extract_samples.py --rom recon/fomt_cn/rom/HMCN_original.gba --out out/voice
python tools/ExtractVoice/hmcn_music.py --rom recon/fomt_cn/rom/HMCN_original.gba --extract 1-210 --out out/music
python tools/ExtractVoice/m4a_emu.py --rom recon/fomt_cn/rom/HMCN_original.gba --extract 1-210 --out out/songs --jobs 4
```

---

## 附录

<details>
<summary><b>代码区功能表</b></summary>

| 地址范围（半开） | 功能分类 | 代表函数/模块 | 函数数 |
|---|---|---|---:|
| `0x08000000–0x0800018C` | ROM 头、ARM 启动/初始化 | 启动代码；AgbMain 之前无函数符号 | 0 |
| `0x0800018C–0x08000914` | 核心运行时 | AgbMain、C++ operator new/delete、pure virtual、SRAM 代理、中断、AScene/SceneMain | 42 |
| `0x08000914–0x080037A8` | 开场剧情 IntroScene | 构造、加载、演出状态机、逐帧绘制、场景接口 | 11 |
| `0x080037A8–0x08007130` | 名牌、新游戏档案、对话框文本 | 对话框文本构造、名牌登记与构造、名称登记、新游戏档案、文本格式化 | 52 |
| `0x08007130–0x08009A50` | 硬件、资源、输入、声音的基础服务 | Handle/Pool、Tile/Palette 槽位、DMA 与内存复制、输入按键、音效/BGM、VBlank、场景帧、任务和事件队列 | 187 |
| `0x08009A50–0x0800FF6C` | 农场、田地、建筑、存储、物品栈、背包 | Farm、FarmHouse、Barn、Coop、FieldPlot、ShippingBin、ToolChest、Fridge、Shelf、RecordPlayer、FoodStack、ToolStack、ArticleStack、RucksackItem、Rucksack | 424 |
| `0x0800FF6C–0x0801002C` | 物品模型补充（more_items） | Rucksack 物品模型的初始化、复制和辅助函数 | 8 |
| `0x0801002C–0x08010328` | GameScene 场景对象 | 场景对象创建、销毁、状态和 getter | 11 |
| `0x08010328–0x0801F85C` | 游戏脚本命令与农场田地、地图的处理 | Script_SetActorPosition、Script_PlayBGM、Script_Talk\*、BlitIndexedBitmap32、DecodePlotChange、ApplyFieldPlotChange、RepairNearestFence、SweepFarmPlotCells | 296 |
| `0x0801F85C–0x08031E70` | AEntity 与角色实体的基础 | AEntity 构造/析构、位置、地图、包围盒、虚函数；角色运动、属性辅助 | 318 |
| `0x08031E70–0x08034A80` | AActorEntity 类 | 构造、位置、动画和朝向、Sprite 刷新；UnkActorEntity | 88 |
| `0x08034A80–0x08034CEC` | ANpcEntity 类 | ANpcEntity 构造/析构 | 8 |
| `0x08034CEC–0x0803A52C` | 实体 AI、角色更新 | AnimalAI_Idle、AnimalAI_Approach、UpdateActorEntity、WanderStep、InitRandomScatterGroup | 220 |
| `0x0803A52C–0x0803D698` | 实体辅助、地图命令对象 | TilemapClearCommand 等 | 84 |
| `0x0803D698–0x0803EB08` | 角色状态机（state_all） | 32 个角色状态函数 | 32 |
| `0x0803EB08–0x0803F578` | 脚本引擎 VM | AScriptEngine/ScriptEngine：Load、LoadById、Opcode、Operand32/16/8、NextInstruction、GetString、Push | 20 |
| `0x0803F578–0x08050C24` | 脚本命令、字符与数字绘制、Window API | Script_GetAnimal、DrawGlyphToTilemap、Fill4bppTiles、WriteNumberTiles、WritePaddedDecimalString、Window_Api\* | 90 |
| `0x08050C24–0x0809AB10` | UI、文字、菜单、背包界面（含部分小游戏和场景辅助） | Window、TextViewer、StartMenu、SelectionScreen、MessageList、RucksackMenu、CookingRecipeScreen、TilePool | 621 |
| `0x0809AB10–0x0809E23C` | 动物与 NPC 类 | Actor、Animal、Pet、Livestock、BarnAnimal、Dog、Horse、Chicken、Cow、Sheep、Npc、Bachelorette、HarvestSprite | 219 |
| `0x0809E23C–0x080D0D2C` | 地图、野外事件、小游戏、道具面板 | NpcDayUpdate、HarvestSpriteAddTaskExp、采集、钓鱼、地图头、碰撞、MinigameScene\*、RunMinigameScene、InitItemListPanel、DrawToolListPanel、SetupMessageWindowGfx | 579 |
| `0x080D0D2C–0x080D30C4` | M4A 音频引擎与数学、工具 | SoundMain、MPlay\*、m4a\*、ply_\*、ArcTan2 | 114 |
| `0x080D30C4–0x080D3378` | 寄存器间接调用 thunk | call_via_r0..r15 | 22 |
| `0x080D3378–0x080E4E0C` | C++ 运行时、通用库、容器、资源、AI 辅助 | memcpy、StringLength、RB-tree、堆分配、ConstructSpriteResourceSet、UploadSortedSpriteRecords、FollowNearTargetAI | 482 |
| `0x080E4E0C–0x080E7A40` | vtable / 只读数据区（非代码） | __vt_\*、vtable_unk_\*、ResourceCache 等 | 0 |

</details>

<details>
<summary><b>数据区主要表</b></summary>

| 地址 | 内容 | 核对方式 |
|---|---|---|
| `0x080E7A50` | C++ 运行库字符串 `"bad_alloc"` | 所在段 `0x080E7A40–0x080E8A6C` 为 C++ 运行库 vtable + 字符串混排 |
| `0x080E8AC0` | 运行库英文报错串：Broken Tool `0x080E8AC0`、No Explanation `0x080E8ACC`、Broken Food `0x080E8ADC`、Broken Article `0x080E8AE8`、Broken Shipment `0x080E8AF8` | 精确起点；紧接 `0x080E8B08` 为 `sToolName00` |
| `0x080E8B08–0x080E9EEC` | `sToolName00…` 工具名/描述串（162 条） | 结束于 `0x080E9EEC` |
| `0x080E9EEC` | `gToolInfo`，81 × 12 B |  |
| `0x080EA2B8–0x080ED3D8` | `sFoodName000` 食物名/描述串（含描述） | 结束于 `0x080ED3D8` |
| `0x080ED3D8` | `gFoodInfo`，171 × 16 B | 确认无误 |
| `0x080EDE88–0x080EF738` | `sArticleName000` 文章串 | 结束于 `0x080EF738` |
| `0x080EF738` | `gArticleInfo`，95 × 12 B | 确认无误 |
| `0x080EFBAC` | `gProductInfo`，103 × 4 B（`{u16, u8 id, u8}`） |  |
| `0x080F8230` | 脚本指针表，1329 项 | `gUnk_080F89D4`；`script_engine.cc` 的 `Load(gUnk_080F89D4[id])`；结束于 `0x080F96F4` |
| `0x08105A24` | 地图表，66 × 0x28 | 结束于 `0x08106474`；随后为 `gPieceTable` |
| `0x08106474` | `gPieceTable`，82 × 0x18 |  |
| `0x0813ABCC` | `gMPlayJumpTableTemplate`，36 × ptr |  |
| `0x0813AC5C` | `gScaleTable`，180 B | 到 `0x0813AD10`；地址差为 180 B |
| `0x0813AD10` | `gFreqTable`，12 × u32 |  |
| `0x0813AD40` | `gPcmSamplesPerVBlankTable`，12 × u16：`96, 132, 176, 224, 264, 304, 352, 448, 528, 608, 672, 704` |  |
| `0x0813AD58` | `gCgbScaleTable`，0x84 B |  |
| `0x0813ADDC` | `gCgbFreqTable`，12 × u16 |  |
| `0x0813ADF4` | `gNoiseTable`，60 B |  |
| `0x0813AE30` | `gCgb3Vol`，16 B |  |
| `0x0813AE40` | `gClockTable`，52 B（前 49 项有效） |  |
| `0x0813AE74` | `gXcmdTable`，12 × ptr |  |
| `0x0813AEA4` | 音色表 A（Voice table A），128 × 12 B | 144 首歌中 37 首使用 |
| `0x0813B4A4` | 音色表 B（Voice table B），128 × 12 B | 144 首歌中 107 首使用；尾部与鼓组表重叠 |
| `0x0813B8F4` | voice 10 鼓组 ToneData 表（kind 0x80），43 × 12 B | 键 0–42 被使用；占 B 尾部 36 条，之后还有 7 条 |
| `0x0813BAF8` | CGB 波形表，32 × 16 B | A 表引用的 8 个都在这里 |
| `0x0813BCF8` | `gMusicPlayerTable`，5 × 12 B | 每项 `num_tracks=8` |
| `0x0813BD34` | `gSongTable`，211 × 8 B | 结束于 `0x0813C3CC`；144 项有轨道，67 项指向 dummy Song |
| `0x0813C3CC` | dummy Song | `track_count=0` |
| `0x0813C3D0` | WaveData 头（16 B）+ 8-bit PCM 混合区（非纯 PCM；CGB 波形表在 `0x0813BAF8`） | voice A #0：freq=8929 Hz，loop_start=14222，size=35886，循环；到 `0x0829E678` 共 `0x1622A8` B |
| `0x0829E678–0x082AD1F0` | Song 数据区（Song 头 + 轨道字节码，约 60 KB） | `0x0829E678` 是 Song 1 的 Song 头，不是歌曲索引表 |

> 音乐区补充：`SongEnt` 为 `{u32 song; u16 ms; u16 me;}`；`ms` 表示 MusicPlayer
> （0–4；BGM 全为 0，音效全为 3），`me` 未被引擎代码读取。`gSongTable` 中有轨道的是
> 索引 1–37、101–193、197–210；指向 dummy Song 的是 0、38–100、194–196（67 项）。
> 音色表 A/B 各 128×12 B，144 首歌中 A 37 首、B 107 首；B 的尾部从 `0x0813B8F4`
> 起被 voice 10 鼓组表占用 36 条，之后还有 7 条。

> `0x08300000` 落在无符号大块 `.cn_fill_079b`（`0x080F9708–0x084E0CE0`，约 3.9 MB）内，不是
> 独立表；该处字节像 4bpp 图块（`0xCC…` nibble 填充），反编译里没有符号，无法确认是“压缩”数据。

</details>
