# HMcn — 牧场物语：矿石镇的伙伴们（中文版）匹配重建

用 agbcc 编译 C/C++ 源码 + 逐段原始字节，产出与发行 ROM **SHA1 完全一致**的镜像。
参考 [StanHash/fomt](https://github.com/StanHash/fomt) 与美版完整反编译工程
**harvest-moon-fomt-decomp**（3,839/3,839 函数 100% 匹配——CN 版缺失函数的移植源）；
两版不是常量偏移，函数大小有差异，偏移逐区漂移。

## 状态

代码区 `0x08000000–0x080E7A40`，948,800 B / 344 段，逐段闭合：

| 生产方式 | 字节 | 占比 |
|---|---:|---:|
| C++ 反编译 | 339,908 | 35.8% |
| C 反编译 | 586,164 | 61.8% |
| 汇编（源码生成） | 504 | 0.1% |
| C（old_agbcc，`src/m4a.c`） | 8,628 | 0.9% |
| **incbin（原始字节，待反编译）** | **13,596** | **1.4%** |

源码已生成 98.6%（C++ 35.8% / C 61.8%）。`cn_fill_066` 的 482 个函数已全部转为
C/C++（72,340 B，含 512 B 对齐填充）；剩余 incbin 共 13,596 B：`cn_fill_066`
数据/vtable 11,304 B、`cn_fill_059` 的 35 个 US 手写汇编 runtime（1,696 B）+24 B 数据、
`cn_merged_incbin` 560 B（含 `0x08007580` / `0x08032770` old_agbcc 与填充）、
`cn_fill_043b` 12 B 对齐填充。`cn_fill_011` 已补完 `f_08006AC0`（仅剩空的 `0712C` 占位）。

## 构建与验证

仓库只放源码。`make` 前自备：

| 需要 | 位置 |
|---|---|
| ARM GNU Toolchain + GNU Make | `PATH` |
| agbcc 工具链（不入库） | 编译器 `notyourav32bit/`（C 前端 = notyourav/agbcc@cp 本地构建、C++ = vendor 32 位 agbcp）；头/库 `vendor/` |
| 残留合并的特殊工具链（不入库） | `vendor/tc_longcall/`（带 `long_call` 补丁的 C 前端）、`vendor/fill041_tc/`（STLport 4.1b4 头树） |
| **中文版原版 ROM** | `recon/fomt_cn/rom/HMCN_original.gba` |

```bash
sha1sum recon/fomt_cn/rom/HMCN_original.gba   # 必须等于 12671948…c7c7
cd recon/fomt_cn && make compare              # 期望输出: hmcn.gba: OK
```

ROM 是**构建输入**而不只是比对样本——assets 里 2,306 条 `.incbin`（约 7.45 MB，
占整颗 ROM 88.8%）都从它取材；SHA1 不符会在 `check-rom` 直接断链。

## 已匹配 / 未匹配

| 目录 | 源文件 | .text 字节 | 内容 |
|---|---:|---:|---|
| `src/`（根） | 58 | 50,820 | `AgbMain` / 中断 / SRAM 存档 / 场景（intro_scene 主函数全 C 化）/ 农场建筑 / 物品 / 主角 |
| `src/cn_fill_011/` | 51 | 14,728 | 名牌登记/新游戏档案/对话框文本（仅剩空的 `f_0800712C` 占位） |
| `src/cn_fill_033/` | 323 | 63,460 | fill033 区 323 个函数已全部转 C/C++（无 incbin 残留） |
| `src/cn_fill_043a1/` | 72 | 71,064 | fill043a1 区 72 个函数已转 C/C++ |
| `src/cn_fill_043a2/` | 9 | 196 | fill043a2 区 9 个函数已转 C/C++ |
| `src/cn_fill_041/` | 75 | 12,384 | fill041 区 75 个函数已转 C/C++ |
| `src/cn_fill_043b/` | 610 | 302,812 | fill043b 区 610/610 个函数已转 C/C++（仅剩 12 B 对齐填充） |
| `src/cn_fill_059/` | 578 | 205,912 | fill059 区 578 个函数已转 C/C++（其余 1,720 B 为 runtime/数据 incbin） |
| `src/cn_fill_066/` | 482 | 72,340 | fill066 区 482/482 个函数已转 C/C++（512 B 为函数尾部 padding；11,304 B 数据/vtable 仍 raw） |
| `src/hardware/` | 174 | 9,436 | hardware 区 174 个函数已转 C/C++（512 B 仍为 incbin，含旧编译器函数 `0x08007580`） |
| `src/code_actor_0809BFE8/` | 64 | 8,756 | code_actor_0809BFE8 区 64 个函数已转 C/C++ |
| `src/code_entities_080320DC/` | 70 | 10,388 | ce320DC 区 70 个函数已转 C/C++（44 B 仍为 incbin，含旧编译器函数 `0x08032770`） |
| `src/code_lib_sram/` | 6 | 404 | code_lib_sram 区 6 个函数已转 C/C++ |
| `src/code_libc_string/` | 7 | 632 | code_libc_string 区 7 个函数已转 C/C++ |
| `src/code_entities/` | 53 | 73,852 | code_entities 区 53 个源文件（原 23 个 `.s` 段已全部转 C/C++） |
| `src/code_entities_08034CEC/` | 208 | 21,792 | 208 个源文件（178 原有 + 30 个原 `.s` 段已转 C/C++；仅 4 B 填充） |
| `src/code_entities_0803D698/` | 1 | 5,232 | **32 个角色状态函数**（`state_all.cc`） |

最近两个硬骨头都是「源码形状 + `.s` 机械后处理」解决，未改编译器：

- `IntroScene_Constructor`（`0x08000914`，1,104 B）：实参寄存器钉桩绕开常量代价，
  字面池用 `analysis/fix_end_pool.py` 重排。
- **BB**（`0x0803D928`，308 B，最后一个角色状态函数）：显式 `goto ret1/ret2` 标签
  锚定共享块位置；case 3 用 `c == 0` 形状避开 agbcc 的 crossjump 合并；分支极性由
  `analysis/fix_state_bb_tail.py` 翻转。32 个函数已合并为单一编译单元 `state_all.cc`，
  24 个按笔记身份命名（`StateFn_Rick`…，符号经 `asm("func_080XXXXX")` 保留）。

### 美版参考移植（纯源码匹配，零 `.s` 后处理）

美版完整反编译工程提供了「原始源码形状」的答案库。intro_scene 三大函数直接移植其对应
源码，全部**纯编译逐字节匹配**（首轮验证即 MATCH，无任何 `.s` 机械后处理）：

| 函数 | CN 地址 | 大小 | 美版源 | 移植差异 |
|---|---|---:|---|---|
| `StepPlay`（演出主循环状态机） | `0x08000FF8` | 2,528 | `sub_0800100C.c` | 符号重命名；3 处虚调用改 `_call_via_r2` 间接形；动画 id +1 |
| `ExecutePhase`（场景装载） | `0x080019D8` | 2,824 | `sub_080019EC.c` | 资源地址/全局表/动画 id 适配 |
| `RunSegment`（逐帧绘制 + DMA） | `0x080024E0` | 4,352 | `sub_080024F4.cpp` | 符号重命名；0x6BC0 组多一处 Render24（CN 增补段，比美版多 32 B） |

CN 比美版多出的 32 字节（RunSegment）为 0x6BC0 组的渲染调用增补，按 CN 反汇编逐站核对
调用序即可定位。既往 60+ 轮的 CSE/调度「死结」均源于重建源码形状与原始源码不同：
形状对上，编译器无需任何改动。

`cn_fill_011`（`0x080037A8`，14,728 B / 51 函数——名牌登记、新游戏档案、对话框文本引擎）
已按同法切分并移植（多数一次命中；063BC 888B 一次命中为本区最大）。本区 CN-US
结构差三类：① ctx 字段偏移整体缩小（-0xC0 / -0x200，逐常量核对）；② US 单函数在 CN
拆成两个（`sub_08005A50` 28B → 16B+12B）；③ 少数函数代码形状不同（`06BBC`/`06C0C`，
已按 CN ROM 逐指令重建并 MATCH）。`f_08006AC0` 已接入，仅剩空的 `f_0800712C` 占位。

`src/code_entities/` 原 23 个 `.s` 汇编段（含 `Dog::Update`）现已全部转为 C/C++。

## 工程结构

- **逐段占位、同名替换**：大块先按函数切成 `.s`（`.byte` 精确复制 ROM 字节，
  201/201 精确），反编译好一个就用同名 `.cc` 替换，`make compare` 逐字节验证。
- **`.s` 机械后处理是合法手段**（不改编译器）：`splice_cn_blobs.py`（C++/CN 字节
  混编）、`fix_end_pool.py`（池重排）、`fix_state_bb_tail.py`（分支极性翻转）、
  `apply_pins.py`（源码 `@pin` 汉化字节覆写，并删除对应重定位）。
- 残留归档保留了原始特殊依赖：`0x0803B0FC` / `0x0801B77C` 用 `vendor/tc_longcall`
  的 long_call patched agbcc；`0x0803AEBC` / `0x0801805C` 用 `vendor/fill041_tc`
  的 STLport 4.1b4；`0x0803ABEC` 用 `-mlong-calls`，`0x080AADB8` 用
  `-fno-strength-reduce`；`f_0809FC30` 的两个入口补了 `extern "C"`。
- fill066 的 482 个函数：`func_080E03D8` 必须用 `-O1`；`func_0803CEA4` 由
  `src/cn_fill_041/f_0803CE00.cc` 导出，`func_0804E98C` 保持原调用目标；旧代码区
  C++ 入口别名 `__as__3CowRC3Cow` / `__as__5SheepRC5Sheep` 等已补回；11,304 B
  数据/vtable 按美版口径保留 raw。
- **编译单元可合并**：同类 `.cc` 合并后逐字节不变（32 个状态函数已实测），
  合并后必须重跑 `make compare`。
- `include/smart_ptr.hh` 有 35 行宏门控改动（仅 `scene_main.cc` 启用），
  其余翻译单元字节不变。
- 已知编译期死锁（源码无解）：寄存器拷贝下沉、常数 CSE、取址方式三类，
  逐例见 `notes/`——**已被美版移植路线推翻**：原始形状对上即可解（见上节）。

## 待办

1. 旧编译器变体：`0x08007580`（402 B，hardware）与 `0x08032770`（34 B，ce320DC）；`src/m4a.c` / `src/m4a_1.s` 仍走 old_agbcc
2. 剩余汇编：`asm/call_via.s`（60 B）、`asm/code_lib_syscall.s`（48 B）与文件头 `assets/cn_fill_000.s` / `cn_fill_001.s`（共 396 B）
3. 可选：`cn_fill_066` 的 11,304 B 数据/vtable 源码化（按美版口径非必需）；`cn_fill_059` 35 个 US 手写汇编 runtime（1,696 B）+24 B 数据按口径不再移植

---

## 附录

<details>
<summary><b>代码区按地址分布（逐段，344 行）</b></summary>

代码区 `0x08000000–0x080E7A40` 全部 344 段，按地址顺序（与 `hmcn.map` 一致，
合计 948,800 字节，无空洞无重叠）。

- **说明**：`cn_fill_011`、`cn_fill_033`、`cn_fill_043b`、`cn_fill_059` 已在源码中按函数拆分，本表按原始大段汇总。
- **push** = 段内 `push {…,lr}`（`0xB5xx` 且 bit8 置位）的数量
- 小函数为主的代码段 6~17 个/KB；大函数块会低到 1.8 个/KB（函数大、序言少）；已知数据区 0.7~0.9 个/KB
- **状态**：C++/C = 已反编译（agbcp/agbcc 前端），汇编 = 仍是汇编，incbin = 原样搬运，混合 = 区段内部分函数已反编译、其余仍为原始字节

| 起始地址 | 大小 | push | 来源 | 状态 |
|---|---:|---:|---|:---:|
| `0x08000000` | 192 | 0 | `assets/cn_fill_000.s` | 汇编 |
| `0x080000C0` | 204 | 0 | `assets/cn_fill_001.s` | 汇编 |
| `0x0800018C` | 340 | 2 | `src/main.cc` | C++ |
| `0x080002E0` | 484 | 7 | `src/sram_proxy_1.cc` | C++ |
| `0x080004C4` | 216 | 9 | `src/interrupt.cc` | C++ |
| `0x0800059C` | 156 | 9 | `src/new.cc` | C++ |
| `0x08000638` | 4 | 0 | `src/pure_virtual.c` | C |
| `0x0800063C` | 432 | 6 | `src/sram_proxy_2.cc` | C++ |
| `0x080007EC` | 64 | 2 | `src/scene.cc` | C++ |
| `0x0800082C` | 232 | 1 | `src/scene_main.cc` | C++ |
| `0x08000914` | 1104 | 1 | `src/intro_scene_08000914.cc` | C++ |
| `0x08000D64` | 184 | 1 | `src/intro_scene_08000D64.cc` | C++ |
| `0x08000E1C` | 320 | 1 | `src/intro_scene_08000E1C.cc` | C++ |
| `0x08000F5C` | 156 | 1 | `src/intro_scene_08000F5C.cc` | C++ |
| `0x08000FF8` | 2528 | 1 | `src/intro_scene_08000FF8.c` | C |
| `0x080019D8` | 2824 | 1 | `src/intro_scene_080019D8.c` | C |
| `0x080024E0` | 4352 | 1 | `src/intro_scene_080024E0.cc` | C++ |
| `0x080035E0` | 312 | 1 | `src/intro_scene_080035E0.cc` | C++ |
| `0x08003718` | 144 | 3 | `src/intro_scene_iface.cc` | C++ |
| `0x080037A8` | 14728 | 46 | `src/cn_fill_011/`（51 函数 C/C++） | C/C++（空占位 0 B） |
| `0x08007130` | 580 | 4 | `src/hw_08007130/`（4 全 C/C++） | C/C++ |
| `0x08007374` | 9948 | 134 | `src/hardware/`（按函数拆分） | 混合（512 B incbin） |
| `0x08009A50` | 1348 | 8 | `src/farm.cc` | C++ |
| `0x08009F94` | 4392 | 20 | `src/field.cc` | C++ |
| `0x0800B0BC` | 528 | 11 | `src/shipping_bin.cc` | C++ |
| `0x0800B2CC` | 884 | 7 | `src/tool_chest.cc` | C++ |
| `0x0800B640` | 644 | 7 | `src/fridge.cc` | C++ |
| `0x0800B8C4` | 636 | 7 | `src/shelf.cc` | C++ |
| `0x0800BB40` | 248 | 3 | `src/record_player.cc` | C++ |
| `0x0800BC38` | 536 | 7 | `src/code_0800BC58.cc` | C++ |
| `0x0800BE50` | 1504 | 29 | `src/farm_house.cc` | C++ |
| `0x0800C430` | 2412 | 33 | `src/coop.cc` | C++ |
| `0x0800CD9C` | 3440 | 46 | `src/barn.cc` | C++ |
| `0x0800DB0C` | 1976 | 45 | `src/item.cc` | C++ |
| `0x0800E2C4` | 112 | 3 | `src/code_0800E2E4.cc` | C++ |
| `0x0800E334` | 3224 | 23 | `src/farmer.cc` | C++ |
| `0x0800EFCC` | 388 | 6 | `src/rucksack_item.cc` | C++ |
| `0x0800F150` | 1028 | 10 | `src/held_item.cc` | C++ |
| `0x0800F554` | 2584 | 26 | `src/rucksack.cc` | C++ |
| `0x0800FF6C` | 192 | 1 | `src/more_items_0800FF6C.c`（8 函数单文件，CN=US-0x34） | C |
| `0x0801002C` | 764 | 7 | `src/game_scene/`（7 全 C） | C |
| `0x08010328` | 63460 | 295 | `src/cn_fill_033/`（323 函数 C/C++） | C/C++ |
| `0x0801FB0C` | 672 | 12 | `src/entity.cc` | C++ |
| `0x0801FDAC` | 72 | 2 | `src/code_entity_08020018.cc` | C++ |
| `0x0801FDF4` | 612 | 6 | `src/code_entities/code_entities.cc` | C++ |
| `0x08020058` | 520 | 6 | `src/code_entities/code_entities.cc` | C++ |
| `0x08020260` | 3136 | 1 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x08020EA0` | 5080 | 37 | `src/code_entities/code_entities.cc` | C++ |
| `0x08022278` | 976 | 1 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x08022648` | 2892 | 19 | `src/code_entities/code_entities.cc` | C++ |
| `0x08023194` | 368 | 4 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x08023304` | 660 | 12 | `src/code_entities/code_entities.cc` | C++ |
| `0x08023598` | 164 | 2 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802363C` | 2068 | 7 | `src/code_entities/code_entities.cc` | C++ |
| `0x08023E50` | 360 | 4 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x08023FB8` | 1280 | 17 | `src/code_entities/code_entities.cc` | C++ |
| `0x080244B8` | 592 | 1 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x08024708` | 860 | 8 | `src/code_entities/code_entities.cc` | C++ |
| `0x08024A64` | 840 | 1 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x08024DAC` | 852 | 5 | `src/code_entities/code_entities.cc` | C++ |
| `0x08025100` | 1124 | 1 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x08025564` | 832 | 6 | `src/code_entities/code_entities.cc` | C++ |
| `0x080258A4` | 808 | 2 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x08025BCC` | 1300 | 6 | `src/code_entities/code_entities.cc` | C++ |
| `0x080260E0` | 11568 | 8 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x08028E10` | 88 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x08028E68` | 2300 | 2 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x08029764` | 28 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x08029780` | 2580 | 2 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802A194` | 392 | 3 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802A31C` | 592 | 1 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802A56C` | 8 | 0 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802A574` | 676 | 1 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802A818` | 424 | 2 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802A9C0` | 340 | 1 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802AB14` | 292 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802AC38` | 432 | 1 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802ADE8` | 524 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802AFF4` | 340 | 1 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802B148` | 184 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802B200` | 1152 | 2 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802B680` | 392 | 6 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802B808` | 468 | 2 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802B9DC` | 924 | 7 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802BD78` | 760 | 5 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802C070` | 4 | 0 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802C074` | 1408 | 1 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802C5F4` | 292 | 2 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802C718` | 3776 | 4 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802D5D8` | 360 | 2 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802D740` | 1256 | 2 | `src/code_entities/`（按函数拆分） | C/C++ |
| `0x0802DC28` | 616 | 1 | `src/code_entities/code_entities.cc` | C++ |
| `0x0802DE90` | 16352 | 11 | `src/code_entities/code_entities.cc` | C++ |
| `0x08031E70` | 848 | 15 | `src/entity_actor.cc` | C++ |
| `0x080321C0` | 10432 | 45 | `src/code_entities_080320DC/`（按函数拆分） | 混合（44 B incbin） |
| `0x08034A80` | 1684 | 7 | `src/npc_entity.cc` | C++ |
| `0x08035114` | 1416 | 1 | `src/code_entities_08034CEC/f_08035114.cc` | C/C++ |
| `0x0803569C` | 56 | 1 | `src/code_entities_08034CEC/f_0803569C.cc` | C++ |
| `0x080356D4` | 56 | 1 | `src/code_entities_08034CEC/f_080356D4.cc` | C++ |
| `0x0803570C` | 208 | 1 | `src/code_entities_08034CEC/f_0803570C.c` | C/C++ |
| `0x080357DC` | 152 | 1 | `src/code_entities_08034CEC/f_080357DC.c` | C/C++ |
| `0x08035874` | 28 | 1 | `src/code_entities_08034CEC/f_08035874.cc` | C++ |
| `0x08035890` | 60 | 1 | `src/code_entities_08034CEC/f_08035890.cc` | C++ |
| `0x080358CC` | 44 | 1 | `src/code_entities_08034CEC/f_080358CC.cc` | C++ |
| `0x080358F8` | 56 | 1 | `src/code_entities_08034CEC/f_080358F8.cc` | C++ |
| `0x08035930` | 44 | 1 | `src/code_entities_08034CEC/f_08035930.cc` | C++ |
| `0x0803595C` | 60 | 1 | `src/code_entities_08034CEC/f_0803595C.cc` | C++ |
| `0x08035998` | 180 | 1 | `src/code_entities_08034CEC/f_08035998.cc` | C++ |
| `0x08035A4C` | 28 | 1 | `src/code_entities_08034CEC/f_08035A4C.cc` | C++ |
| `0x08035A68` | 48 | 1 | `src/code_entities_08034CEC/f_08035A68.cc` | C++ |
| `0x08035A98` | 60 | 1 | `src/code_entities_08034CEC/f_08035A98.cc` | C++ |
| `0x08035AD4` | 48 | 1 | `src/code_entities_08034CEC/f_08035AD4.cc` | C++ |
| `0x08035B04` | 60 | 1 | `src/code_entities_08034CEC/f_08035B04.cc` | C++ |
| `0x08035B40` | 44 | 1 | `src/code_entities_08034CEC/f_08035B40.cc` | C++ |
| `0x08035B6C` | 60 | 1 | `src/code_entities_08034CEC/f_08035B6C.cc` | C++ |
| `0x08035BA8` | 44 | 1 | `src/code_entities_08034CEC/f_08035BA8.cc` | C++ |
| `0x08035BD4` | 60 | 1 | `src/code_entities_08034CEC/f_08035BD4.cc` | C++ |
| `0x08035C10` | 48 | 1 | `src/code_entities_08034CEC/f_08035C10.cc` | C++ |
| `0x08035C40` | 56 | 1 | `src/code_entities_08034CEC/f_08035C40.cc` | C++ |
| `0x08035C78` | 44 | 1 | `src/code_entities_08034CEC/f_08035C78.cc` | C++ |
| `0x08035CA4` | 56 | 1 | `src/code_entities_08034CEC/f_08035CA4.cc` | C++ |
| `0x08035CDC` | 44 | 1 | `src/code_entities_08034CEC/f_08035CDC.cc` | C++ |
| `0x08035D08` | 60 | 1 | `src/code_entities_08034CEC/f_08035D08.cc` | C++ |
| `0x08035D44` | 48 | 1 | `src/code_entities_08034CEC/f_08035D44.cc` | C++ |
| `0x08035D74` | 60 | 1 | `src/code_entities_08034CEC/f_08035D74.cc` | C++ |
| `0x08035DB0` | 44 | 1 | `src/code_entities_08034CEC/f_08035DB0.cc` | C++ |
| `0x08035DDC` | 60 | 1 | `src/code_entities_08034CEC/f_08035DDC.cc` | C++ |
| `0x08035E18` | 180 | 1 | `src/code_entities_08034CEC/f_08035E18.cc` | C++ |
| `0x08035ECC` | 28 | 1 | `src/code_entities_08034CEC/f_08035ECC.cc` | C++ |
| `0x08035EE8` | 48 | 1 | `src/code_entities_08034CEC/f_08035EE8.cc` | C++ |
| `0x08035F18` | 60 | 1 | `src/code_entities_08034CEC/f_08035F18.cc` | C++ |
| `0x08035F54` | 44 | 1 | `src/code_entities_08034CEC/f_08035F54.cc` | C++ |
| `0x08035F80` | 60 | 1 | `src/code_entities_08034CEC/f_08035F80.cc` | C++ |
| `0x08035FBC` | 48 | 1 | `src/code_entities_08034CEC/f_08035FBC.cc` | C++ |
| `0x08035FEC` | 56 | 1 | `src/code_entities_08034CEC/f_08035FEC.cc` | C++ |
| `0x08036024` | 48 | 1 | `src/code_entities_08034CEC/f_08036024.cc` | C++ |
| `0x08036054` | 60 | 1 | `src/code_entities_08034CEC/f_08036054.cc` | C++ |
| `0x08036090` | 44 | 1 | `src/code_entities_08034CEC/f_08036090.cc` | C++ |
| `0x080360BC` | 60 | 1 | `src/code_entities_08034CEC/f_080360BC.cc` | C++ |
| `0x080360F8` | 44 | 1 | `src/code_entities_08034CEC/f_080360F8.cc` | C++ |
| `0x08036124` | 60 | 1 | `src/code_entities_08034CEC/f_08036124.cc` | C++ |
| `0x08036160` | 44 | 1 | `src/code_entities_08034CEC/f_08036160.cc` | C++ |
| `0x0803618C` | 56 | 1 | `src/code_entities_08034CEC/f_0803618C.cc` | C++ |
| `0x080361C4` | 180 | 1 | `src/code_entities_08034CEC/f_080361C4.cc` | C++ |
| `0x08036278` | 28 | 1 | `src/code_entities_08034CEC/f_08036278.cc` | C++ |
| `0x08036294` | 48 | 1 | `src/code_entities_08034CEC/f_08036294.cc` | C++ |
| `0x080362C4` | 52 | 1 | `src/code_entities_08034CEC/f_080362C4.cc` | C++ |
| `0x080362F8` | 44 | 1 | `src/code_entities_08034CEC/f_080362F8.cc` | C++ |
| `0x08036324` | 60 | 1 | `src/code_entities_08034CEC/f_08036324.cc` | C++ |
| `0x08036360` | 180 | 1 | `src/code_entities_08034CEC/f_08036360.cc` | C++ |
| `0x08036414` | 28 | 1 | `src/code_entities_08034CEC/f_08036414.cc` | C++ |
| `0x08036430` | 48 | 1 | `src/code_entities_08034CEC/f_08036430.cc` | C++ |
| `0x08036460` | 56 | 1 | `src/code_entities_08034CEC/f_08036460.cc` | C++ |
| `0x08036498` | 44 | 1 | `src/code_entities_08034CEC/f_08036498.cc` | C++ |
| `0x080364C4` | 56 | 1 | `src/code_entities_08034CEC/f_080364C4.cc` | C++ |
| `0x080364FC` | 68 | 1 | `src/code_entities_08034CEC/f_080364FC.cc` | C++ |
| `0x08036540` | 28 | 1 | `src/code_entities_08034CEC/f_08036540.cc` | C++ |
| `0x0803655C` | 48 | 1 | `src/code_entities_08034CEC/f_0803655C.cc` | C++ |
| `0x0803658C` | 60 | 1 | `src/code_entities_08034CEC/f_0803658C.cc` | C++ |
| `0x080365C8` | 44 | 1 | `src/code_entities_08034CEC/f_080365C8.cc` | C++ |
| `0x080365F4` | 56 | 1 | `src/code_entities_08034CEC/f_080365F4.cc` | C++ |
| `0x0803662C` | 44 | 1 | `src/code_entities_08034CEC/f_0803662C.cc` | C++ |
| `0x08036658` | 60 | 1 | `src/code_entities_08034CEC/f_08036658.cc` | C++ |
| `0x08036694` | 196 | 1 | `src/code_entities_08034CEC/f_08036694.cc` | C++ |
| `0x08036758` | 28 | 1 | `src/code_entities_08034CEC/f_08036758.cc` | C++ |
| `0x08036774` | 48 | 1 | `src/code_entities_08034CEC/f_08036774.cc` | C++ |
| `0x080367A4` | 60 | 1 | `src/code_entities_08034CEC/f_080367A4.cc` | C++ |
| `0x080367E0` | 44 | 1 | `src/code_entities_08034CEC/f_080367E0.cc` | C++ |
| `0x0803680C` | 60 | 1 | `src/code_entities_08034CEC/f_0803680C.cc` | C++ |
| `0x08036848` | 76 | 1 | `src/code_entities_08034CEC/f_08036848.cc` | C++ |
| `0x08036894` | 28 | 1 | `src/code_entities_08034CEC/f_08036894.cc` | C++ |
| `0x080368B0` | 48 | 1 | `src/code_entities_08034CEC/f_080368B0.cc` | C++ |
| `0x080368E0` | 52 | 1 | `src/code_entities_08034CEC/f_080368E0.cc` | C++ |
| `0x08036914` | 48 | 1 | `src/code_entities_08034CEC/f_08036914.cc` | C++ |
| `0x08036944` | 72 | 1 | `src/code_entities_08034CEC/f_08036944.cc` | C++ |
| `0x0803698C` | 80 | 1 | `src/code_entities_08034CEC/f_0803698C.cc` | C++ |
| `0x080369DC` | 56 | 1 | `src/code_entities_08034CEC/f_080369DC.cc` | C++ |
| `0x08036A14` | 44 | 1 | `src/code_entities_08034CEC/f_08036A14.cc` | C++ |
| `0x08036A40` | 48 | 1 | `src/code_entities_08034CEC/f_08036A40.cc` | C++ |
| `0x08036A70` | 48 | 1 | `src/code_entities_08034CEC/f_08036A70.cc` | C++ |
| `0x08036AA0` | 48 | 1 | `src/code_entities_08034CEC/f_08036AA0.cc` | C++ |
| `0x08036AD0` | 44 | 1 | `src/code_entities_08034CEC/f_08036AD0.cc` | C++ |
| `0x08036AFC` | 48 | 1 | `src/code_entities_08034CEC/f_08036AFC.cc` | C++ |
| `0x08036B2C` | 44 | 1 | `src/code_entities_08034CEC/f_08036B2C.cc` | C++ |
| `0x08036B58` | 104 | 2 | `src/code_entities_08034CEC/f_08036B58.cc` | C++ |
| `0x08036BC0` | 68 | 1 | `src/code_entities_08034CEC/f_08036BC0.cc` | C++ |
| `0x08036C04` | 128 | 1 | `src/code_entities_08034CEC/f_08036C04.c` | C/C++ |
| `0x08036C84` | 28 | 1 | `src/code_entities_08034CEC/f_08036C84.cc` | C++ |
| `0x08036CA0` | 92 | 1 | `src/code_entities_08034CEC/f_08036CA0.cc` | C++ |
| `0x08036CFC` | 160 | 1 | `src/code_entities_08034CEC/f_08036CFC.cc` | C++ |
| `0x08036D9C` | 64 | 1 | `src/code_entities_08034CEC/f_08036D9C.cc` | C++ |
| `0x08036DDC` | 80 | 1 | `src/code_entities_08034CEC/f_08036DDC.cc` | C++ |
| `0x08036E2C` | 128 | 2 | `src/code_entities_08034CEC/f_08036E2C.cc` | C++ |
| `0x08036EAC` | 300 | 1 | `src/code_entities_08034CEC/f_08036EAC.cc` | C++ |
| `0x08036FD8` | 40 | 0 | `src/code_entities_08034CEC/f_08036FD8.cc` | C++ |
| `0x08037000` | 452 | 1 | `src/code_entities_08034CEC/f_08037000.cc` | C/C++ |
| `0x080371C4` | 4 | 0 | `src/code_entities_08034CEC/f_080371C4.cc` | C++ |
| `0x080371C8` | 40 | 1 | `src/code_entities_08034CEC/f_080371C8.cc` | C++ |
| `0x080371F0` | 20 | 1 | `src/code_entities_08034CEC/f_080371F0.cc` | C++ |
| `0x08037204` | 36 | 1 | `src/code_entities_08034CEC/f_08037204.cc` | C++ |
| `0x08037228` | 168 | 1 | `src/code_entities_08034CEC/f_08037228.cc` | C++ |
| `0x080372D0` | 44 | 1 | `src/code_entities_08034CEC/f_080372D0.cc` | C++ |
| `0x080372FC` | 176 | 1 | `src/code_entities_08034CEC/f_080372FC.c` | C/C++ |
| `0x080373AC` | 16 | 0 | `src/code_entities_08034CEC/f_080373AC.cc` | C++ |
| `0x080373BC` | 20 | 1 | `src/code_entities_08034CEC/f_080373BC.cc` | C++ |
| `0x080373D0` | 168 | 1 | `src/code_entities_08034CEC/f_080373D0.cc` | C++ |
| `0x08037478` | 48 | 1 | `src/code_entities_08034CEC/f_08037478.cc` | C++ |
| `0x080374A8` | 176 | 1 | `src/code_entities_08034CEC/f_080374A8.c` | C/C++ |
| `0x08037558` | 16 | 0 | `src/code_entities_08034CEC/f_08037558.cc` | C++ |
| `0x08037568` | 20 | 1 | `src/code_entities_08034CEC/f_08037568.cc` | C++ |
| `0x0803757C` | 164 | 1 | `src/code_entities_08034CEC/f_0803757C.cc` | C++ |
| `0x08037620` | 44 | 1 | `src/code_entities_08034CEC/f_08037620.cc` | C++ |
| `0x0803764C` | 52 | 1 | `src/code_entities_08034CEC/f_0803764C.cc` | C++ |
| `0x08037680` | 16 | 0 | `src/code_entities_08034CEC/f_08037680.cc` | C++ |
| `0x08037690` | 92 | 1 | `src/code_entities_08034CEC/f_08037690.cc` | C++ |
| `0x080376EC` | 128 | 1 | `src/code_entities_08034CEC/f_080376EC.cc` | C++ |
| `0x0803776C` | 44 | 1 | `src/code_entities_08034CEC/f_0803776C.cc` | C++ |
| `0x08037798` | 52 | 1 | `src/code_entities_08034CEC/f_08037798.cc` | C++ |
| `0x080377CC` | 16 | 0 | `src/code_entities_08034CEC/f_080377CC.cc` | C++ |
| `0x080377DC` | 20 | 1 | `src/code_entities_08034CEC/f_080377DC.cc` | C++ |
| `0x080377F0` | 116 | 1 | `src/code_entities_08034CEC/f_080377F0.c` | C/C++ |
| `0x08037864` | 120 | 1 | `src/code_entities_08034CEC/f_08037864.c` | C/C++ |
| `0x080378DC` | 56 | 1 | `src/code_entities_08034CEC/f_080378DC.c` | C/C++ |
| `0x08037914` | 56 | 1 | `src/code_entities_08034CEC/f_08037914.c` | C/C++ |
| `0x0803794C` | 40 | 1 | `src/code_entities_08034CEC/f_0803794C.cc` | C++ |
| `0x08037974` | 40 | 1 | `src/code_entities_08034CEC/f_08037974.cc` | C++ |
| `0x0803799C` | 96 | 1 | `src/code_entities_08034CEC/f_0803799C.cc` | C++ |
| `0x080379FC` | 92 | 1 | `src/code_entities_08034CEC/f_080379FC.cc` | C++ |
| `0x08037A58` | 44 | 1 | `src/code_entities_08034CEC/f_08037A58.cc` | C++ |
| `0x08037A84` | 24 | 1 | `src/code_entities_08034CEC/f_08037A84.cc` | C++ |
| `0x08037A9C` | 108 | 1 | `src/code_entities_08034CEC/f_08037A9C.cc` | C++ |
| `0x08037B08` | 164 | 1 | `src/code_entities_08034CEC/f_08037B08.c` | C/C++ |
| `0x08037BAC` | 48 | 1 | `src/code_entities_08034CEC/f_08037BAC.cc` | C++ |
| `0x08037BDC` | 84 | 1 | `src/code_entities_08034CEC/f_08037BDC.cc` | C++ |
| `0x08037C30` | 24 | 1 | `src/code_entities_08034CEC/f_08037C30.cc` | C++ |
| `0x08037C48` | 28 | 1 | `src/code_entities_08034CEC/f_08037C48.cc` | C++ |
| `0x08037C64` | 32 | 1 | `src/code_entities_08034CEC/f_08037C64.cc` | C++ |
| `0x08037C84` | 112 | 1 | `src/code_entities_08034CEC/f_08037C84.cc` | C++ |
| `0x08037CF4` | 20 | 1 | `src/code_entities_08034CEC/f_08037CF4.cc` | C++ |
| `0x08037D08` | 8 | 0 | `src/code_entities_08034CEC/f_08037D08.cc` | C++ |
| `0x08037D10` | 172 | 1 | `src/code_entities_08034CEC/f_08037D10.c` | C/C++ |
| `0x08037DBC` | 112 | 1 | `src/code_entities_08034CEC/f_08037DBC.cc` | C++ |
| `0x08037E2C` | 84 | 1 | `src/code_entities_08034CEC/f_08037E2C.cc` | C++ |
| `0x08037E80` | 28 | 0 | `src/code_entities_08034CEC/f_08037E80.cc` | C++ |
| `0x08037E9C` | 8 | 0 | `src/code_entities_08034CEC/f_08037E9C.cc` | C++ |
| `0x08037EA4` | 496 | 1 | `src/code_entities_08034CEC/f_08037EA4.c` | C/C++ |
| `0x08038094` | 32 | 1 | `src/code_entities_08034CEC/f_08038094.cc` | C++ |
| `0x080380B4` | 20 | 1 | `src/code_entities_08034CEC/f_080380B4.cc` | C++ |
| `0x080380C8` | 24 | 1 | `src/code_entities_08034CEC/f_080380C8.cc` | C++ |
| `0x080380E0` | 32 | 1 | `src/code_entities_08034CEC/f_080380E0.cc` | C++ |
| `0x08038100` | 8 | 0 | `src/code_entities_08034CEC/f_08038100.cc` | C++ |
| `0x08038108` | 36 | 1 | `src/code_entities_08034CEC/f_08038108.cc` | C++ |
| `0x0803812C` | 356 | 1 | `src/code_entities_08034CEC/f_0803812C.cc` | C++ |
| `0x08038290` | 64 | 1 | `src/code_entities_08034CEC/f_08038290.cc` | C++ |
| `0x080382D0` | 68 | 1 | `src/code_entities_08034CEC/f_080382D0.cc` | C++ |
| `0x08038314` | 48 | 1 | `src/code_entities_08034CEC/f_08038314.cc` | C++ |
| `0x08038344` | 400 | 1 | `src/code_entities_08034CEC/f_08038344.cc` | C/C++ |
| `0x080384D4` | 96 | 1 | `src/code_entities_08034CEC/f_080384D4.cc` | C++ |
| `0x08038534` | 24 | 1 | `src/code_entities_08034CEC/f_08038534.cc` | C++ |
| `0x0803854C` | 16 | 1 | `src/code_entities_08034CEC/f_0803854C.cc` | C++ |
| `0x0803855C` | 16 | 1 | `src/code_entities_08034CEC/f_0803855C.cc` | C++ |
| `0x0803856C` | 20 | 1 | `src/code_entities_08034CEC/f_0803856C.cc` | C++ |
| `0x08038580` | 16 | 1 | `src/code_entities_08034CEC/f_08038580.cc` | C++ |
| `0x08038590` | 16 | 1 | `src/code_entities_08034CEC/f_08038590.cc` | C++ |
| `0x080385A0` | 20 | 1 | `src/code_entities_08034CEC/f_080385A0.cc` | C++ |
| `0x080385B4` | 264 | 1 | `src/code_entities_08034CEC/f_080385B4.cc` | C/C++ |
| `0x080386BC` | 328 | 1 | `src/code_entities_08034CEC/f_080386BC.c` | C/C++ |
| `0x08038804` | 896 | 1 | `src/code_entities_08034CEC/f_08038804.c` | C/C++ |
| `0x08038B84` | 160 | 1 | `src/code_entities_08034CEC/f_08038B84.cc` | C++ |
| `0x08038C24` | 16 | 0 | `src/code_entities_08034CEC/f_08038C24.cc` | C++ |
| `0x08038C34` | 24 | 1 | `src/code_entities_08034CEC/f_08038C34.cc` | C++ |
| `0x08038C4C` | 40 | 1 | `src/code_entities_08034CEC/f_08038C4C.cc` | C++ |
| `0x08038C74` | 496 | 1 | `src/code_entities_08034CEC/f_08038C74.cc` | C/C++ |
| `0x08038E64` | 100 | 2 | `src/code_entities_08034CEC/f_08038E64.cc` | C++ |
| `0x08038EC8` | 140 | 1 | `src/code_entities_08034CEC/f_08038EC8.cc` | C++ |
| `0x08038F54` | 60 | 1 | `src/code_entities_08034CEC/f_08038F54.cc` | C++ |
| `0x08038F90` | 4 | 0 | `src/code_entities_08034CEC/f_08038F90.cc` | C++ |
| `0x08038F94` | 4 | 0 | `src/code_entities_08034CEC/f_08038F94.cc` | C++ |
| `0x08038F98` | 264 | 1 | `src/code_entities_08034CEC/f_08038F98.c` | C/C++ |
| `0x080390A0` | 4 | 0 | `src/code_entities_08034CEC/f_080390A0.cc` | C++ |
| `0x080390A4` | 588 | 1 | `src/code_entities_08034CEC/f_080390A4.c` | C/C++ |
| `0x080392F0` | 408 | 1 | `src/code_entities_08034CEC/f_080392F0.c` | C/C++ |
| `0x08039488` | 20 | 1 | `src/code_entities_08034CEC/f_08039488.cc` | C++ |
| `0x0803949C` | 412 | 1 | `src/code_entities_08034CEC/f_0803949C.c` | C/C++（4 B 填充） |
| `0x08039638` | 284 | 1 | `src/code_entities_08034CEC/f_08039638.c` | C/C++ |
| `0x08039754` | 112 | 1 | `src/code_entities_08034CEC/f_08039754.c` | C/C++ |
| `0x080397C4` | 44 | 1 | `src/code_entities_08034CEC/f_080397C4.cc` | C++ |
| `0x080397F0` | 4 | 0 | `src/code_entities_08034CEC/f_080397F0.cc` | C++ |
| `0x080397F4` | 748 | 1 | `src/code_entities_08034CEC/f_080397F4.c` | C/C++ |
| `0x08039AE0` | 16 | 0 | `src/code_entities_08034CEC/f_08039AE0.cc` | C++ |
| `0x08039AF0` | 60 | 1 | `src/code_entities_08034CEC/f_08039AF0.cc` | C++ |
| `0x08039B2C` | 16 | 0 | `src/code_entities_08034CEC/f_08039B2C.cc` | C++ |
| `0x08039B3C` | 112 | 1 | `src/code_entities_08034CEC/f_08039B3C.cc` | C++ |
| `0x08039BAC` | 128 | 1 | `src/code_entities_08034CEC/f_08039BAC.cc` | C++ |
| `0x08039C2C` | 184 | 1 | `src/code_entities_08034CEC/f_08039C2C.cc` | C/C++ |
| `0x08039CE4` | 64 | 1 | `src/code_entities_08034CEC/f_08039CE4.cc` | C++ |
| `0x08039D24` | 436 | 1 | `src/code_entities_08034CEC/f_08039D24.c` | C/C++ |
| `0x08039ED8` | 60 | 1 | `src/code_entities_08034CEC/f_08039ED8.cc` | C++ |
| `0x08039F14` | 416 | 1 | `src/code_entities_08034CEC/f_08039F14.c` | C/C++ |
| `0x0803A0B4` | 20 | 0 | `src/code_entities_08034CEC/f_0803A0B4.cc` | C++ |
| `0x0803A0C8` | 28 | 0 | `src/code_entities_08034CEC/f_0803A0C8.cc` | C++ |
| `0x0803A0E4` | 68 | 1 | `src/code_entities_08034CEC/f_0803A0E4.cc` | C++ |
| `0x0803A128` | 1028 | 1 | `src/code_entities_08034CEC/f_0803A128.c` | C/C++ |
| `0x0803A52C` | 268 | 5 | `src/code_entities_08034CEC/f_0803A52C.cc` | C++ |
| `0x0803A638` | 12384 | 69 | `src/cn_fill_041/`（75 函数 C/C++） | C/C++ |
| `0x0803D698` | 5232 | 32 | `src/code_entities_0803D698/state_all.cc` | C++ |
| `0x0803EB08` | 2632 | 13 | `src/script_engine.cc` | C++ |
| `0x0803F550` | 71064 | 70 | `src/cn_fill_043a1/`（72 函数 C/C++） | C/C++ |
| `0x08050AE8` | 48 | 4 | `src/window_a.cc` | C++ |
| `0x08050B18` | 196 | 7 | `src/cn_fill_043a2/`（9 函数 C/C++） | C/C++ |
| `0x08050BDC` | 12 | 1 | `src/window.cc` | C++ |
| `0x08050BE8` | 60 | 5 | `src/window_b.cc` | C++ |
| `0x08050C24` | 273856 | 453 | `src/cn_fill_043b/`（按函数拆分） | C/C++（12 B 填充） |
| `0x080939E4` | 8 | 0 | `src/code_080939E4.cc` | C++ |
| `0x080939EC` | 1172 | 17 | `src/cn_fill_043b/` | C/C++ |
| `0x08093E80` | 8 | 0 | `src/code_08093E80.cc` | C++ |
| `0x08093E88` | 760 | 12 | `src/cn_fill_043b/` | C/C++ |
| `0x08094180` | 8 | 0 | `src/code_08094180.cc` | C++ |
| `0x08094188` | 568 | 4 | `src/cn_fill_043b/` | C/C++ |
| `0x080943C0` | 24 | 0 | `src/code_080943C0.cc` | C++ |
| `0x080943D8` | 26468 | 58 | `src/cn_fill_043b/` | C/C++ |
| `0x0809AB3C` | 40 | 2 | `src/actor.cc` | C++ |
| `0x0809AB64` | 512 | 9 | `src/animal.cc` | C++ |
| `0x0809AD64` | 296 | 5 | `src/pet.cc` | C++ |
| `0x0809AE8C` | 980 | 6 | `src/livestock.cc` | C++ |
| `0x0809B260` | 428 | 6 | `src/barn_animal.cc` | C++ |
| `0x0809B40C` | 508 | 4 | `src/dog.cc` | C++ |
| `0x0809B608` | 148 | 4 | `src/horse.cc` | C++ |
| `0x0809B69C` | 228 | 7 | `src/chicken.cc` | C++ |
| `0x0809B780` | 332 | 7 | `src/cow.cc` | C++ |
| `0x0809B8CC` | 340 | 8 | `src/sheep.cc` | C++ |
| `0x0809BA20` | 184 | 2 | `src/code_actor_0809BFE8.cc` | C++ |
| `0x0809BAD8` | 8756 | 46 | `src/code_actor_0809BFE8/` | C/C++ |
| `0x0809DD0C` | 388 | 6 | `src/npc.cc` | C++ |
| `0x0809DE90` | 464 | 7 | `src/bachelorette.cc` | C++ |
| `0x0809E060` | 476 | 8 | `src/harvest_sprite.cc` | C++ |
| `0x0809E23C` | 207632 | 475 | `src/cn_fill_059/`（578 函数 C/C++） | 混合（其余 1,720 B incbin） |
| `0x080D0D4C` | 3100 | 7 | `src/m4a_1.s` | 汇编 |
| `0x080D1968` | 5528 | 40 | `src/m4a.c` | 未归类 |
| `0x080D2F00` | 48 | 0 | `asm/code_lib_syscall.s` | 汇编 |
| `0x080D2F30` | 404 | 6 | `src/code_lib_sram/` | C/C++ |
| `0x080D30C4` | 60 | 0 | `asm/call_via.s` | 汇编 |
| `0x080D3100` | 632 | 7 | `src/code_libc_string/` | C/C++ |
| `0x080D3378` | 83656 | 463 | `src/cn_fill_066/`（482 函数 C/C++）+ raw data/vtable | 混合（11,304 B raw；12 B vtable 来自 `fill043b`） |

</details>

<details>
<summary><b>数据区主要表（已核对，26 行）</b></summary>

| 地址 | 内容 | 核对方式 |
|---|---|---|
| `0x080E4E80` | 指针表（指向 `0x080D37xx` 等代码） | 8 个字里 4 个是指向代码区的指针，其余为 0 |
| `0x080E7A50` | 第一段 ≥8 字符 ASCII | 实测为 `"bad_alloc"`（C++ 运行库串） |
| `0x080E8AE0` | 英文串区 | 实测含 `"Broken Article"` 等 |
| `0x080EA2B8` | **物品名区**（kind 0 表第 0 项指向此处） | 解出 `羌普 / 马铃薯 / 黄瓜 / …` |
| `0x080ED3D8` | 物品表 kind 0：171 项 × 16 B | 由本项目逆向确定 |
| `0x080EF738` | 物品表 kind 1：95 项 × 12 B | 同上 |
| `0x080F8230` | 脚本指针表，1329 项 | 代码常量 `hm/gen.py: SCRIPT_TABLE` |
| `0x08105A24` | 地图表，66 项 × 0x28 | 代码常量 `hm/gen.py: MAP_TABLE` |
| `0x0813AEA4` | 音色表（128 条），条目指向采样区 | 首项第 2 个字 = `0x0813C3D0` |
| `0x0813C3D0` | 采样 / 波形数据，≈1.38 MB | 到 `0x0829E678` 的差值 |
| `0x0829E678` | 歌曲表（144 首），条目引用音色表 | 首项第 2 个字 = `0x0813AEA4` |
| `0x08300000+` | 压缩图形 / 其余数据 | 未核实 |

**已否掉的几个「疑似代码块」**（逐个十六进制核对过）：

| 地址 | 判据 | 结论 |
|---|---|---|
| `0x080F9000` | `d0 3f 5b 08 …` → `0x085B3FD0…` | 指针表 → 数据 |
| `0x08108000` | `8c cc 92 7a …` | 文本/图形 → 数据 |
| `0x0813C000` | `00 00 00 00 cc c3 13 08` → 指向采样 | 指针 → 数据 |
| `0x080E9000` | `8f e4 8f cd …` | Shift-JIS 文本 → 数据 |
| `0x080D5000` | `40 00 08 40 21 88 …` → `lsls/ands/ldrh` | 真代码 ✓ |
</details>

<details>
<summary><b>ROM 布局分析</b></summary>

## ROM 布局

代码 / 数据分界在 **`0x080E4E80`**。

```
0x08000000 ────────────────────────────► 0x080E4E80   代码区  937,600 B
0x080E4E80 ────────────────────────────► 0x08800000   数据区  7,451,008 B
```

判定依据（可复现）：统计每个 4 KB 窗口里 Thumb 函数标记
（`push {…,lr}` 即 `0xB5xx` 且 bit8 置位）的密度，在 `0x080E4E80` 前后塌陷。

| 窗口 | 标记数 / 2048 半字 |
|---|---:|
| `0x080E3000` | 43 |
| `0x080E4000` | 15 |
| `0x080E5000` | 13 |
| `0x080E6000` | 2 |

> ⚠ **不是绝对边界**：`0x080E4E80` 之上仍有零星代码与只读表
> （如函数 `0x080E6BA0`、脚本 VM 虚表 `0x080E6C58`）。
> 说「主体代码到此结束」准确，说「此地址之上没有代码」不准确。

**代码区拆分现状**：`0x080D3378..0x080E4E0C` 的 482 个函数已由
`src/cn_fill_066/` 的 C/C++ 源码生成；`0x080E4E0C..0x080E6F8C` 的 8,576 B 与
`0x080E6F98..0x080E7A40` 的 2,728 B 仍为 raw 数据/vtable（合计 11,304 B），
`0x080E6F8C` 的 `__vt_13ResourceCache` 仍由 `src/cn_fill_043b/` 提供。

### 代码区细分

| 区间 | 大小 | 内容 |
|---|---|---|
| `0x08000000–0x080000C0` | 192 B | ROM 头 + ARM 启动 |
| `0x080000C0–0x080D4000` | ~848 KB | 主程序（游戏逻辑 / 地图引擎 / 脚本 VM / 声音） |
| `0x080D4000–0x080D5000` | 4 KB | **不是零填充**，Thumb 解码为合理的位域操作代码 |
| `0x080D5000–0x080E4E80` | ~63 KB | 第二段代码（C++ 游戏逻辑，含虚调用），**未逐段拆分** |

</details>
