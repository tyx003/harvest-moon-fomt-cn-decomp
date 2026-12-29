# HMcn · 牧场物语：矿石镇的伙伴们

[English](README.md) · **简体中文**

HMcn 是 GBA《牧场物语：矿石镇的伙伴们》**贴吧 2013 完美汉化版**的匹配反编译工程。该版本由矿石镇有爱小组基于日版制作。

工程使用 agbcc 工具链编译 C/C++ 源码，将汇编代码和数据按原地址链接成 ROM。**只有产物与输入 ROM 的每一个字节都相同，才算匹配成功。**

[匹配进度](#status) · [开始构建](#build) · [验证与调试](#verification) · [目录结构](#layout) · [提取工具](#tools) · [ROM 地址索引](#reference)

<a id="status"></a>

## 匹配进度

**目标版本已通过 `make compare` 逐字节比对。** 当前参与构建的 3,092 个 C/C++ 编译单元均已移除显式寄存器绑定、空 `asm` 约束和整段裸汇编函数体。

- [背包升级](src/rucksack.cc)和 [NPC 日程更新](src/f_08034C94.c)已分别改用 C++ 和 C 实现。
- [开场场景构造函数](src/intro_scene_08000914.cc)现在由编译器直接生成与原版一致的字面池布局，无需再用脚本调整。

C/C++ 源码中唯一保留的内联汇编指令是 [m4a.c](src/343M4ASoundEngine/m4a.c) 中的 GBA BIOS 调用 `swi 0x2A`。用于指定链接符号名的 GCC 标签不生成指令。工程仍使用独立汇编文件和原 ROM 数据。

主代码区 `[0x08000000, 0x080E4E0C)` 不再从 ROM 切取代码，也不再用二进制文件替换函数体。[田地](src/field.cc)和[牲畜生产](src/barn.cc)逻辑由 C++ 编译；[除法与取模](src/340RuntimeDivision/runtime_div.s)、[解压与随机数](src/342RuntimeUnpackAndRandom/runtime_unpack.s)使用 Thumb 汇编源码。

仍有两点需要区分：构建时通过 [apply_pins.py](analysis/apply_pins.py) 在 `0x080A2F0A` 写入两条 Thumb NOP（共 4 字节），复现汉化版取消的一次调用；解压器还会跳转到主代码区外的 `0x0827A730`，该处汉化代码仍由输入 ROM 提供。

## 目标 ROM

| 项目 | 说明 |
| --- | --- |
| 版本 | 贴吧 2013 完美汉化版 · 矿石镇有爱小组 |
| 大小 | 8 MiB（8,388,608 字节） |
| SHA-1 | `12671948b0aafa155237973fc709fc21348c07c7` |
| 输入 | `recon/fomt_cn/rom/HMCN_original.gba` |
| 输出 | `recon/fomt_cn/hmcn.gba` |

> **请自备目标版本的 ROM，仓库不包含该镜像。** 构建前会校验输入文件的 SHA-1。日版、美版和其他汉化版不能直接替代此版本。

原 ROM 既是比对基准，也是构建所需的数据来源。[assets](recon/fomt_cn/assets/) 中的 2,135 条 `.incbin` 指令共读取 7,393,740 字节，占整个镜像的 88.1%。这个比例描述的是直接引用的字节量，不能用来推算还有多少函数尚未反编译。

<a id="build"></a>

## 在 Windows 上构建

| 依赖 | 配置方式 |
| --- | --- |
| Python 3.12 或更高版本 | 确保能在命令行运行 `python`。构建过程仅使用标准库。 |
| Arm GNU Toolchain 15.2.Rel1（`arm-none-eabi`） | 需单独安装。将 `bin` 目录加入 `PATH`，或让 `ARM_GNU_BIN` 指向该目录。工具的二进制文件须与[锁定清单](toolchain/arm-gnu.lock.json)一致。 |
| `agbcc`、`old_agbcc`、`agbcp` 及配套文件 | 已随仓库提供，详见[工具链说明](toolchain/README.md)。构建时按 [SHA256SUMS](toolchain/SHA256SUMS) 校验。 |

将 ROM 放到上表的输入路径，然后从**仓库根目录**运行：

```powershell
cd recon/fomt_cn
python build.py check
python build.py compare
```

`check` 仅校验环境和输入文件，不编译源码。`compare` 构建镜像并逐字节比对。成功时，最后一行应为：

```text
hmcn.gba: OK
```

<a id="verification"></a>

## 验证与调试

以下命令均在 `recon/fomt_cn/` 目录下运行。GNU Make 为可选依赖；`make compare` 调用的就是 `python build.py compare`。

| 命令 | 用途 |
| --- | --- |
| `python build.py compare` | 增量编译、重新链接并比对。依赖文件会跟踪头文件和汇编引用的输入。 |
| `python build.py compare --force` | 强制重编全部目标后比对，用于排除旧目标文件的影响。 |
| `python build.py build` | 仅构建，跳过最终的逐字节比对。构建成功不代表匹配成功。 |
| `python build.py warnings` | 扫描 C/C++ 编译诊断，写入 `build/warnings.json`。 |
| `python build.py warnings --check` | 额外检查[警告白名单](recon/fomt_cn/warnings_allowlist.json)，出现未登记的警告时返回非零退出码。 |
| `python -B -m unittest -v test_matching` | 检查构建失败处理、依赖追踪和脚本边界。未提供 ROM 时会跳过依赖原版数据的测试。 |
| `python build.py clean` | 清理构建产物，保留输入 ROM。 |

**比对失败时**，先记录首个差异的文件偏移。将偏移加上 `0x08000000` 即可得到 GBA ROM 地址，再通过 `hmcn.map` 或[链接脚本](recon/fomt_cn/fomt_cn.lds)定位对应的段。

**修改匹配源码时**，请留意寄存器分配、栈布局和指令顺序。部分看似多余的表达式是复现原始机器码所必需的。替换写法后以 `compare` 通过为准；有意改变游戏行为的修改应与匹配工作分开。

### 后续计划

- 继续核对主代码区外的汉化例程和数据表。
- 研究其他基于日版的汉化版本。每个版本都需要独立的基准 ROM 和匹配验证。

<a id="layout"></a>

## 目录结构

| 路径 | 内容 |
| --- | --- |
| [src/](src/) | C/C++ 实现，部分函数仍以 ROM 地址命名 |
| [include/](include/) | 共享类型、类声明及硬件定义 |
| [asm/](asm/) | 汇编例程及运行时辅助函数 |
| [analysis/](analysis/) | 汉化版目标文件补丁工具 |
| [recon/fomt_cn/](recon/fomt_cn/) | 构建驱动、链接脚本及从 ROM 引用的数据段 |
| [toolchain/](toolchain/) | 固定版本的编译器前端、头文件及校验清单 |

<a id="tools"></a>

## 提取工具

[ExtractTools](tools/ExtractTools/) 用于提取游戏数据，[ExtractVoice](tools/ExtractVoice/) 用于提取和渲染音频。两套工具独立于构建流程，只读取 ROM，不会改写原文件。

以下示例从**仓库根目录**运行，而不是从构建目录运行。使用 `--out` 指定输出位置，使用 `--help` 查看各工具的参数。若缺少可选的字形或名称映射表，部分文本会显示为 `?` 或数字 ID。

多数工具也支持通过环境变量 `HMCN_ROM` 指定输入。下方示例显式传入 `--rom`，便于确认每条命令读取的版本。

### 使用示例

事件脚本导出仅需 Python。以下命令提取前 10 个脚本及其原始容器：

```powershell
$rom = "recon/fomt_cn/rom/HMCN_original.gba"
python tools/ExtractTools/extract_scripts.py --rom $rom --out out/scripts --ids 1-10 --raw
```

地图、精灵图导出和两种音乐渲染器需要 `numpy`，模拟原版音频引擎还需要 `unicorn`。在同一个 PowerShell 会话中运行：

```powershell
python -m pip install numpy unicorn
python tools/ExtractTools/extract_maps.py --rom $rom --out out/maps --maps 0-65 --layers
python tools/ExtractVoice/m4a_emu.py --rom $rom --extract 1-210 --out out/songs --jobs 4
```

### 工具一览

| 工具 | 用途与输出 |
| --- | --- |
| [extract_items.py](tools/ExtractTools/extract_items.py) | 工具、食物、物品和出货品表及名称/描述 → `items.json`、`items.txt` |
| [extract_scripts.py](tools/ExtractTools/extract_scripts.py) | 事件脚本 RIFF 容器、反汇编和文本 → `manifest.json`、`all.txt`；`--json` 额外写 `scripts.json`，`--raw` 额外写原始容器 |
| [extract_actors.py](tools/ExtractTools/extract_actors.py) | 角色名和脚本使用统计 → `actors.json`、`actors.txt`、`actors.csv`（依赖 `extract_scripts.py`） |
| [extract_maps.py](tools/ExtractTools/extract_maps.py) | 地图表、解压后的图块/调色板/图层和 PNG 预览 → `maps.json`、`mapNN*.png`；选项 `--maps`、`--layers`、`--raw` |
| [extract_pieces.py](tools/ExtractTools/extract_pieces.py) | 地图零件表 `gPieceTable` → `pieces.json`、`pieces.txt` |
| [extract_schedules.py](tools/ExtractTools/extract_schedules.py) | 角色日程 → `schedules.json`、`schedules.txt` |
| [extract_sprites.py](tools/ExtractTools/extract_sprites.py) | 立绘、物品、角色和小组件 → `manifest.json`、`viewer.html`、帧 PNG 和动画 JSON；选项 `--banks`、`--no-viewer` |
| [extract_samples.py](tools/ExtractVoice/extract_samples.py) | DirectSound 采样、CGB 波形表、试听和清单 → `samples/*.wav`、`waves/*.bin`、`waves/*.wav`、`samples_manifest.csv` |
| [hmcn_music.py](tools/ExtractVoice/hmcn_music.py) | 独立的 M4A 歌曲渲染器 → `songNNN.wav`；选项 `--list`、`--extract`、`--seconds`、`--out` |
| [m4a_emu.py](tools/ExtractVoice/m4a_emu.py) | 用 Unicorn 模拟运行原版 M4A 引擎 → 13,379 Hz、16-bit 立体声 WAV；选项 `--list`、`--song N --out FILE`、`--extract RANGE`、`--resume`、`--trim`、`--manifest`、`--jobs N` |

## 参考项目

- [StanHash/fomt](https://github.com/StanHash/fomt)：原作代码与工程结构参考。
- [Cyphco/harvest-moon-fomt-decomp](https://github.com/Cyphco/harvest-moon-fomt-decomp)：美版匹配反编译工程，用于对照函数实现。

部分源码迁移与修正由 DeepSeek 辅助完成。字节匹配只能验证产物一致，不能保证推断出的名称、类型及注释都准确。

<a id="reference"></a>

## ROM 地址索引

下表使用目标汉化版在 GBA 地址空间中的地址，区间包含起点、不含终点。部分符号名沿用了其他版本的地址后缀，定位时请以本表的地址列为准。

<details>
<summary><b>代码区与函数数量</b></summary>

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
| `0x080D30C4–0x080D3378` | 寄存器间接调用跳板 | call_via_r0..r15 | 22 |
| `0x080D3378–0x080E4E0C` | C++ 运行时、通用库、容器、资源、AI 辅助 | memcpy、StringLength、RB-tree、堆分配、ConstructSpriteResourceSet、UploadSortedSpriteRecords、FollowNearTargetAI | 482 |
| `0x080E4E0C–0x080E7A40` | vtable / 只读数据区（非代码） | __vt_\*、vtable_unk_\*、ResourceCache（C++）；槽位使用真实 Thumb 符号 | 0 |

</details>

<details>
<summary><b>数据表与音频布局</b></summary>

| 地址 | 内容 | 核对方式 |
|---|---|---|
| `0x080E7A50` | C++ 运行库字符串 `"bad_alloc"` | 所在段 `0x080E7A40–0x080E8A6C` 为 C++ 运行库 vtable + 字符串混排 |
| `0x080E8AC0` | 运行库英文报错串：Broken Tool `0x080E8AC0`、No Explanation `0x080E8ACC`、Broken Food `0x080E8ADC`、Broken Article `0x080E8AE8`、Broken Shipment `0x080E8AF8` | 精确起点；紧接 `0x080E8B08` 为 `sToolName00` |
| `0x080E8B08–0x080E9EEC` | `sToolName00…` 工具名/描述串（162 条） | 结束于 `0x080E9EEC` |
| `0x080E9EEC` | `gToolInfo`，81 × 12 B |  |
| `0x080EA2B8–0x080ED3D8` | `sFoodName000` 食物名/描述串（含描述） | 结束于 `0x080ED3D8` |
| `0x080ED3D8` | `gFoodInfo`，171 × 16 B | 确认无误 |
| `0x080EDE88–0x080EF738` | `sArticleName000` 物品名称与说明文本 | 结束于 `0x080EF738` |
| `0x080EF738` | `gArticleInfo`，95 × 12 B | 确认无误 |
| `0x080EFBAC` | `gProductInfo`，103 × 4 B（`{u16, u8 id, u8}`） |  |
| `0x080F0D74` | 待机动画权重，4 × 4 B | [cn_animation.c](src/cn_animation.c) 中的 `gIdleAnimations`，段 `.cn_idle` |
| `0x080F0F22` | 坐标对，4 × 4 B | [cn_animation.c](src/cn_animation.c) 中的 `gCoordinateTable`，段 `.cn_coords`；别名 `gUnk_080F0F22` |
| `0x080F12DC–0x080F3834` | 10 个 NPC 日程块：75 个日程、374 个事件、141 条路径（119 条 `TimedKey`、22 条 `RouteStep`） | [cn_schedules.c](src/cn_schedules.c) 中的类型化数据，段 `.cn_sched_0`–`.cn_sched_9`；每块末尾保留 `bad_alloc`；选择函数通过重定位引用 |
| `0x080F8230` | 脚本指针表，1329 项 | `gScriptTable`；[script_engine.cc](src/142ScriptEngine/script_engine.cc) 的 `Load(gScriptTable[id])`；结束于 `0x080F96F4` |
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
