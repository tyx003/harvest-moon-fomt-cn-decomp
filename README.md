# HMcn — 牧场物语：矿石镇的伙伴们（中文版）匹配重建

用 agbcc 编译 C/C++ 源码 + 逐段原始字节，产出与发行 ROM **SHA1 完全一致**的镜像。

使用版本：贴吧 2013 完美汉化版（矿石镇有爱小组）
SHA1：`12671948b0aafa155237973fc709fc21348c07c7`
该版本以日版（JP）为蓝本，代码区与日版高度相似。

参考 [StanHash/fomt](https://github.com/StanHash/fomt) 与美版完整反编译工程
**[harvest-moon-fomt-decomp](https://github.com/Cyphco/harvest-moon-fomt-decomp)**（3,839/3,839 函数匹配）。

## **DeepSeek 迁移/应用修正代码，或有缺陷。**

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

ROM 是**构建输入**而不只是比对样本——assets 里 2,296 条 `.incbin`（约 7.45 MB，
占整颗 ROM 88.8%）都从它取材；SHA1 不符会在开始编译前直接失败。

> 备注：如果比对对象是不同于本项目的构建版本，只有在其同样基于日版（JP）时，
> 才建议对代码区做归一化比对；代码区域可能较接近，但不保证通过微调源码/填充区
> 即可达成 `match`。

## 待办

1. 仍有 8 个源码使用 asm 内嵌调用特定寄存器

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
| `0x080E7A50` | 第一段 ≥8 字符 ASCII | 实测为 `"bad_alloc"`（C++ 运行库串） |
| `0x080E8AE0` | 英文串区 | 实测含 `"Broken Article"` 等 |
| `0x080EA2B8` | **物品名区**（kind 0 表第 0 项指向此处） | 解出 `羌普 / 马铃薯 / 黄瓜 / …` |
| `0x080ED3D8` | 物品表 kind 0：171 项 × 16 B | 由本项目逆向确定 |
| `0x080EF738` | 物品表 kind 1：95 项 × 12 B | 同上 |
| `0x080F8230` | 脚本指针表，1329 项 | 由本项目逆向确定 |
| `0x08105A24` | 地图表，66 项 × 0x28 | 由本项目逆向确定 |
| `0x0813AEA4` | 音色表（128 条），条目指向采样区 | 首项第 2 个字 = `0x0813C3D0` |
| `0x0813C3D0` | 采样 / 波形数据，≈1.38 MB | 到 `0x0829E678` 的差值 |
| `0x0829E678` | 歌曲表（144 首），条目引用音色表 | 首项第 2 个字 = `0x0813AEA4` |
| `0x08300000+` | 压缩图形 / 其余数据 | 未核实 |

> 注：可执行代码到 `0x080E4E0C` 为止；`0x080E4E0C–0x080E7A40` 是 vtable/只读数据。
> `0x080E4E80` 是主体代码/数据的统计分界，不是 vtable 或 section 边界。
> `0x080E7A40–0x080E7A4F` 是下一段 `gUnk_080E7A40` 的开头 16 字节零填充，
> `0x080E7A50` 才是 `"bad_alloc"` 字符串。

<details>
<summary><b>ROM 布局分析</b></summary>

## ROM 布局

按 4KB 窗口统计的主体代码/数据分界在 **`0x080E4E80`**（不是实际 section/vtable 边界）。

```
0x08000000 ────────────────────────────► 0x080E4E80   主体代码（统计）  937,600 B
0x080E4E80 ────────────────────────────► 0x08800000   主体数据（统计）  7,451,008 B
```

**代码/只读数据拆分现状**：`0x080D3378..0x080E4E0C` 的 482 个函数已由
`src/` 的 C/C++ 源码生成；`0x080E4E0C..0x080E6F8C` 的 8,576 B 与
`0x080E6F98..0x080E7A40` 的 2,728 B 仍为 raw 数据/vtable（合计 11,304 B），
`0x080E6F8C` 的 `__vt_13ResourceCache` 仍由 `src/` 提供。

</details>
</details>
