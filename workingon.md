# 反编译工作交接（workingon）

> 给下一个会话的 agent。看完这份就能直接开工。
> 配套阅读：`SKILL.md`（工具手册）、`analysis/data/README.md`（锚点规则的权威版本）。
>
> **本文件已于 2026-11-04 按实测口径全面更新**：所有统计数字都来自对 1328 个脚本的
> 完整线性解析，并已用两种独立的 `args` 推导方式交叉验证。旧版数字（276 / 57,116 /
> `0x03D`=681）已作废，原因见 §8.5。

---

## §0 一句话目标

```
把 calls.json 从 56 条填到 309 条。
```

**反编译 = 让 VM 操作码有语义。** 不是写新工具，不是分析脚本，不是渲染地图。

```
当前覆盖率：56 条占 70,368 / 75,523 次调用 = 93.2%
```

---

## §1 现在到哪了

| 层面 | 状态 |
|---|---|
| 字节层（构建可复现） | ✅ **100%** — `make compare` → `hmcn.gba: OK`，0 字节差异 |
| 语义层（操作码有名字） | ⚠️ **18.1%**（条数）/ **93.2%**（调用次数） — `calls.json` 56 / 309 |

```
ROM SHA1        12671948b0aafa155237973fc709fc21348c07c7
脚本总数        1328（1328/1328 全部可解析，0 例外）
不同 call 操作码  309
调用总次数      75,523
已锚定          56 条
```

`progress.json` 里 `done: 1456` **不要误读** —— 那些 `evidence_scope` 几乎全是 `build`，
只证明「这个函数的字节来自某个 obj」，不证明「它干什么」。

---

## §2 下一步：Top 20（实测频次）

Top 20 覆盖 **61,180 / 75,523 = 81.0%** 的调用 —— 做完这 20 个，剩下的 289 个操作码
合计只占 19%。

| 排名 | 操作码 | 调用次数 | 状态 |
|---:|---|---:|---|
| 1 | `0x03D` | 15614 | ✅ `sysCall` |
| 2 | `0x021` | 6381 | ✅ `talkDisplay` |
| 3 | `0x02F` | 5965 | ✅ `talkSetFace` |
| 4 | `0x00D` | 4447 | ✅ `setActorAnim` |
| 5 | `0x020` | 4400 | ✅ `talkClose` |
| 6 | `0x01F` | 4145 | ✅ `talkBegin` |
| 7 | `0x02C` | 3618 | ✅ `talkShowName` |
| 8 | `0x005` | 2411 | ✅ `setActorFacing` |
| 9 | `0x03E` | 1849 | ✅ `sysCallEx` |
| 10 | `0x036` | 1795 | ✅ `setWaitCount` |
| 11 | `0x002` | 1679 | ✅ `setActorPosition` |
| 12 | `0x031` | 1386 | ✅ `talkShowHeartLevel` |
| 13 | `0x080` | 1246 | ✅ `markTwoStage` |
| 14 | `0x0FB` | 1013 | ✅ `talkDisplayEx` |
| 15 | `0x07D` | 983 | ✅ `addFriendship` |
| 16 | `0x00C` | 943 | ✅ `setCurrentActor` |
| 17 | `0x08A` | 867 | 待锚定（`actor->[+0x14]->vt[0x38](actor,0)`，虚表槽语义未知） |
| 18 | `0x034` | 849 | ✅ `transitionStartRev` |
| 19 | `0x033` | 822 | ✅ `transitionStart` |
| 20 | `0x082` | 767 | ✅ `readFlagB` |

**Top 20 只剩 1 个待锚定**：`0x08A`(867)，且已确认**不可命名**
（虚表槽 +0x38 基类即 nullsub，见 §8.6），不必再花时间。
下一个 20 名区间（21–40）合计约 6,000 次，可以整段推进。

---

## §3 单个 call 的完整流程

### 3.1 环境

```bash
export PATH=/c/msys64/usr/bin:/c/ARMGNU/bin:$PATH
export PYTHONIOENCODING=utf-8
cd /d/Gba/analysis
PY=C:/Users/Administrator/.dsh/dsh-runtimes/dsh-primary-runtime/dependencies/python/python.exe
```

### 3.2 找 handler 地址 —— **不用再扫 `bl` 了，表是已知的**

```bash
# 分派器 0x0803F550，表基址 0x0803F578，共 327 项，ID 上界 0x146(326)
"$PY" -c "
import struct
rom=open(r'D:\Gba\recon\fomt_cn\rom\HMCN_original.gba','rb').read()
t=0x3F578
for k in (0x021,0x02F,0x00D,0x020,0x01F):
    print('0x%03X -> 0x%08X' % (k, struct.unpack_from('<I',rom,t+k*4)[0]))
"
```

反汇编印证（`hmcn.elf` 符号表只有 `R` 类型，整个 ROM 是个 data blob，别指望 `T`）：

```
0803F550  push {r4,r5,r6,r7,lr}
0803F55C  r5 = r0                 ; ctx，**全部 handler 都用 r5 作基址**
0803F55E  r0 = 0x146              ; 上界 326
0803F564  bls ok                  ; 越界 -> 0x080451E6 报错
0803F56A  r0 = id*4
0803F56C  r1 = 0x0803F578         ; 表基址（字面量在 0x0803F574）
0803F570  r0 = [r0]
0803F572  mov pc, r0              ; 尾调用 handler（**偶数地址，保持 Thumb 态**）
```

handler 的返回是 `pop {r4}; pop {r0}; bx r0` —— 直接把分派器存的 lr 弹进 r0 再跳回，
所以 handler 是「返回给调用分派器的人」，不是返回给分派器。

### 3.3 反汇编 handler

```bash
NEXT=<表里下一个更大的 handler 地址，或已知函数边界>

arm-none-eabi-objdump -D -b binary -m armv4t -M force-thumb \
  --adjust-vma=0x08000000 \
  --start-address=0x<handler> --stop-address=0x$NEXT \
  recon/fomt_cn/rom/HMCN_original.gba
```

handler 的固定骨架（照着套就能读）：

```
r6 = r5 + 0x24            ; VM 参数栈基址
r4 = r5 + 0x1B4           ; &sp
[弹 N 个参数]             ; 每个参数 = 3 条指令 + 一次 subs/str
r0 = *(r5+0x354)          ; 子对象（文本框/GameObject 都在它下面 +4 里）
bl <引擎>                 ; ← 真正的语义在这里
bl 0x08044DDA             ; 有返回值时：把 r2 推回 VM 栈
bl 0x080451E6 / 0x080412FE ; 无返回值时的收尾
```

### 3.4 数参数个数 —— **掩码别写窄了**

每个参数弹出都以 `subs r0, rN, #1` 结尾，但 **N 不是固定的**：

```
subs r0, r1, #1 = 0x1E48
subs r0, r2, #1 = 0x1E50      <- 旧文档只写了这个，会漏掉一大半
subs r0, r3, #1 = 0x1E58

正确判据：  (hw & 0xFFC0) == 0x1E40
```

**更可靠的办法是脚本侧反推**：统计每个 call 前「连续 push 指令」的个数。
两法一致才写进 `args`（本轮 9 个操作码全部一致）。

### 3.5 推断语义

必须能写出**中文的一句话说明**，例如：

```
setActorFacing: 读 byte[actor+0x20]，与实参比较，不同则 strb 写回并重算动画
```

写不出来 → 说明还没看懂 → 保持 `unknown`，不要猜。

### 3.6 填 calls.json

文件：`analysis/data/curated/calls.json`

```json
"0x7D": {
  "name": "addFriendship",
  "label": "好感度 += n",
  "args": 2,
  "category": "action",
  "confidence": "confirmed",
  "handler": "0x08041884",
  "evidence": {
    "addr": "0x0809DDA8",
    "bytes": "00b5021c107a4018002801da002002e0",
    "note": "ldrb 读 byte[record+8] -> adds 加 n -> cmp/bge 下界 0 -> cmp/ble 上界 255",
    "verified_rom_sha1": "12671948b0aafa155237973fc709fc21348c07c7"
  }
}
```

| 字段 | 规则 |
|---|---|
| `bytes` | **固定 16 字节原始字节**（32 hex），不是半字 |
| `addr` | 证据位置，**不一定是函数入口**；要指向能独立支撑结论的最短指令序列的起点 |
| `note` | 必须能逐条对上指令 |
| `args` | 栈参数个数；handler 弹参数个数 与 脚本侧 push 个数 双验证 |

**不要手抄 bytes** —— 用 `hm anchor` 生成：

```bash
"$PY" tools/hm.py anchor --addr 0x0809DDA8 --note "..."
```

### 3.7 验证

```bash
"$PY" tools/hm.py verify
```

| 退出码 | 含义 |
|---:|---|
| 0 | 通过 |
| 1 | 检查失败 —— 你的数据/ROM 有问题 |
| 3 | 工具异常 —— 环境/脚本有问题，别怀疑数据 |

### 3.8 提交

每锚定一批就提交一次，不要攒太多。

---

## §4 已有的 56 条

| 操作码 | 名字 | 说明 | args | 次数 |
|---|---|---|---:|---:|
| `0x03D` | `sysCall` | 二级系统调用（表 0x0804575C，590 项，有返回值） | 1 | 15614 |
| `0x021` | `talkDisplay` | 显示文本（字符串下标，速度 0x100） | 1 | 6381 |
| `0x02F` | `talkSetFace` | 设置说话者立绘（全局立绘表 id 0..183） | 1 | 5965 |
| `0x00D` | `setActorAnim` | 设置角色动画 ID | 2 | 4447 |
| `0x020` | `talkClose` | 关闭对话框文本框 | 0 | 4400 |
| `0x01F` | `talkBegin` | 打开对话框文本框 | 0 | 4145 |
| `0x02C` | `talkShowName` | 显示说话者名字（按角色 id 查 43 项名字表） | 1 | 3618 |
| `0x005` | `setActorFacing` | 设置角色朝向 | 2 | 2411 |
| `0x03E` | `sysCallEx` | 三级系统调用（表 0x08048E5C，562 项） | 2 | 1849 |
| `0x036` | `setWaitCount` | 写等待计数 +0xE0 并进入等待状态 0x15 | 1 | 1795 |
| `0x002` | `setActorPosition` | 设置角色位置 | 4 | 1679 |
| `0x031` | `talkShowHeartLevel` | 按数值分档设置对话框心形图标（0..6） | 1 | 1386 |
| `0x080` | `markTwoStage` | 两阶段标记实体 | 1 | 1246 |
| `0x0FB` | `talkDisplayEx` | 显示文本（速度 0x40，等待状态 0x11） | 1 | 1013 |
| `0x07D` | `addFriendship` | 好感度 += n | 2 | 983 |
| `0x00C` | `setCurrentActor` | 选定当前角色（存 +0xE4，状态置 0x16） | 1 | 943 |
| `0x034` | `transitionStartRev` | 启动屏幕过渡（反向，VM 状态 0x13） | 2 | 849 |
| `0x033` | `transitionStart` | 启动屏幕过渡（正向，VM 状态 0x12） | 2 | 822 |
| `0x082` | `readFlagB` | 查标志B（+9 bit7） | 1 | 767 |
| `0x03F` | `heldItemInvalid` | 手持物 ID 越界判定（1 = 超出该类别有效范围） | 0 | 759 |
| `0x037` | `runScript` | 运行脚本（按脚本索引 1..1328） | 1 | 698 |
| `0x006` | `getActorFacing` | 读角色朝向 | 1 | 669 |
| `0x00A` | `moveActorY` | 沿 Y 轴移动角色到 y（速度 Q16.16） | 3 | 570 |
| `0x011` | `setActorAnimMode` | 设置角色动画帧号与 2 态模式 | 3 | 539 |
| `0x014` | `getActorLocation` | 读角色地点 | 1 | 537 |
| `0x01B` | `playSong` | 播放音效（在 MusicPlayer 区间里找空闲通道） | 2 | 537 |
| `0x013` | `oppositeFacing` | 取反方向（0↔1, 2↔3） | 1 | 486 |
| `0x07C` | `readFriendship` | 读好感度 | 1 | 481 |
| `0x00F` | `disableActor` | 禁用角色（地点字段置 0x234） | 1 | 456 |
| `0x023` | `talkDisplayInstant` | 显示文本（瞬显，速度 0） | 1 | 438 |
| `0x008` | `moveActorX` | 沿 X 轴移动角色到 x（速度 Q16.16） | 3 | 425 |
| `0x083` | `readFlagC` | 查标志C（+10 bit0） | 1 | 403 |
| `0x022` | `talkDisplayFast` | 显示文本（快档，速度 0x40） | 1 | 322 |
| `0x086` | `getActorPoints` | 读角色点数（u16[记录+0x14]） | 1 | 314 |
| `0x087` | `addActorPoints` | 角色点数 += delta（钳位 0-65535） | 2 | 285 |
| `0x0F0` | `clearFlag34C4` | 清 GameData+0x34C4 标志为 0 | 0 | 243 |
| `0x019` | `playBgm` | 播放 BGM（第1参 0/1/2 选变体，第2参为歌曲号） | 2 | 241 |
| `0x081` | `readFlagA` | 查标志A（+9 bit6） | 1 | 190 |
| `0x030` | `talkClearFace` | 重置立绘写入标志（清 TextBox+0x1DC 的 bit0） | 0 | 142 |
| `0x003` | `getActorX` | 读角色 X 坐标 | 1 | 140 |
| `0x0EF` | `setFlag34C4` | 置 GameData+0x34C4 标志为 1 | 0 | 136 |
| `0x004` | `getActorY` | 读角色 Y 坐标 | 1 | 124 |
| `0x017` | `cameraMove` | 相机移动（调 GameObject vt[+0x24]） | 3 | 110 |
| `0x040` | `heldItemKind` | 读手持物品类别（0..5，无物品 -1） | 0 | 107 |
| `0x042` | `heldItemIdCrop` | 取手持作物类物品 ID（类别 0，上限 170；无物品 -1） | 0 | 97 |
| `0x043` | `heldItemIdFlower` | 取手持花卉毛线类物品 ID（类别 1，上限 94；无物品 -1） | 0 | 86 |
| `0x018` | `cameraWait` | 等待相机移动结束 | 0 | 85 |
| `0x038` | `setTextSlotNum` | 文本替换槽 = 格式化后的数值（槽号, 值） | 2 | 85 |
| `0x03A` | `setTextSlot` | 文本替换槽 = 字符串（槽号, 串指针） | 2 | 81 |
| `0x041` | `heldItemFlag` | 读手持物品标志位 bit3（无物品 0） | 0 | 78 |
| `0x010` | `setActorNode88` | 写角色显示节点 +0x88 字节 | 2 | 53 |
| `0x085` | `readBit7` | 读 +9 bit7 | 1 | 41 |
| `0x084` | `setFlagB_clearBits` | 置 +9 bit7（标志B）并清 bit5（临时） | 1 | 40 |
| `0x07E` | `setFriendship` | 好感度 = n | 2 | 26 |
| `0x012` | `clearActorNode8A` | 清角色显示节点 +0x8A 的 bit0-1（撤销 0x011 的模式） | 1 | 26 |
| `0x07F` | `readBits0to4` | 读 +9 bit0-4（5 位值） | 1 | 5 |

---

## §5 ⚠ 不要做的事

### 5.1 不要把脚本分析当目标

```
hm show / show-text / find-text / show-map
```

这些是**证据工具**，不是目标。它们里唯一对反编译直接有用的两件事：

1. 统计某个 call 的**调用点参数**，推出 `args`；
2. 看**相邻 call**，猜测语义（本轮靠这个确认了对话骨架 `0x01F → 0x02F → 0x02C → 0x021 → 0x020`）。

**判断标准：这个动作有没有让 calls.json 增加一个条目？没有就不是反编译。**

### 5.2 不要批量导出 / 不要做界面

```
不做批量导出（精灵、文本、地图）
不做编辑器界面
不做音频录制
```

### 5.3 不要猜

```
看不懂 -> confidence 保持 unknown，不填 confirmed
推不出 args -> args 留空，不要填 0
```

宁可留 285 个 unknown，也不要 309 个错的 confirmed。

### 5.4 不要改文本长度

```
回写/保存前必须检查脚本长度，必须等长或更短
```

（本条目前用不上，但涉及写 ROM 时有效）

---

## §6 关键文件

```
D:/Gba/
├── workingon.md                     <- 本文件
├── SKILL.md                         <- 工具手册
├── analysis/
│   ├── hm/
│   │   ├── rom.py                   Rom 类、sha1、u8/u16/u32、bytes_at
│   │   ├── opcodes.py               SIZE/NAME/CATEGORY 表
│   │   ├── disasm.py                VM 反汇编（--script / --addr）
│   │   ├── show.py                  语义块视图（证据工具）
│   │   ├── text.py                  文本解码
│   │   ├── tilemap.py               RLE 解压
│   │   ├── render.py                地图渲染
│   │   ├── gen.py                   数据表生成
│   │   └── verify.py                锚点校验
│   ├── tools/hm.py                  统一 CLI
│   ├── out/                         临时脚本（gitignore，随便写）
│   └── data/
│       ├── rom.json                 ROM 身份（sha1 基线）
│       ├── README.md                锚点规则 / 退出码 / 格式说明（权威）
│       ├── curated/calls.json       <- 你要填的文件
│       ├── progress.json            账本
│       └── generated/               4 张自动生成的表（禁止手改）
├── recon/fomt_cn/
│   ├── Makefile                     构建
│   ├── hmcn.elf                     符号表来源（nm / objdump 用；只有 R 类型）
│   ├── rom/HMCN_original.gba        基准 ROM（gitignore，需自备）
│   └── scripts/ci.sh                三层 CI
└── ref/
    ├── fomt/                        美版反编译（fomt.gba + fomt.elf）
    └── FOMT-DOC-master/             美版逆向文档（★ 极有价值）
        ├── EventScripts.txt         ★ VM 结构体逐字段 + 操作码语义
        ├── TextBoxes.txt            ★ TextBox 结构体逐字段（含状态枚举）
        ├── Entities.txt             ★ 实体/角色结构体
        ├── GameData.txt
        └── tools/functions.mary     ★ 美版脚本函数表（但编号 +1 偏位，见 §8.4）
```

---

## §7 开工前自检

```bash
# 1. ROM 在不在（期望 8388608 字节）
ls -l recon/fomt_cn/rom/HMCN_original.gba

# 2. 构建还对不对（期望 hmcn.gba: OK）
cd recon/fomt_cn && make -j8 && make compare

# 3. 账本还对不对（期望 verify: 56 ok, 0 warn, 0 error, 0 todo）
cd /d/Gba/analysis && "$PY" tools/hm.py verify

# 4. 当前锚定数（期望 56）
"$PY" -c "import json; d=json.load(open('data/curated/calls.json',encoding='utf-8')); print(len(d['calls']))"
```

---

## §8 已确认的结构事实（本轮新增，省你大量重挖）

### 8.1 一级分派表

```
分派器   0x0803F550          handler 进入时 r5 = ctx
表基址   0x0803F578          327 项 × u32，条目为偶数 Thumb 地址
ID 上界  0x146 (326)         越界走 0x080451E6
辅助     vm_push 0x0803F52C（参数栈容量 100，越界静默丢弃）
         vm_push 结果 0x08044DDA（有返回值的 call 用它）
脚本表   0x080F8230（字面量在 0x0803F510）
```

### 8.2 二级分派表（`0x03D` 专用）

`0x03D` 是**最高频的 call（15,614 次）**，它不是普通函数，是「系统调用」：

```
handler 0x08040DD8  弹 1 个选择子 n
引擎    0x08045734
          804573E  ldr r0,=589(0x24D)   ; 上界
          8045742  bls ok               ; n > 589 -> 0x08048E14 返回 0
          804574A  ldr r1,=0x0804575C   ; 二级表基址
          8045750  mov pc,r0            ; 尾调用子处理函数
二级表  0x0804575C          590 项，全为互不相同的代码指针
子函数   0x08046094 起       以 r2=ctx 工作，统一尾部 0x08048E16 返回 r0
                             0x080466B6 即 ldr r0,[r0] 后转该尾部 = 返回 *(r0)
返回     handler 用 0x08044DDA 把 r0 推回 VM 栈
```

**590 个子函数一个都不弹栈**，所以 `0x03D` 恒为 1 参。
要给脚本反汇编器加名字，得再建一张 `subtable[n] -> 名字` 的表（`calls.json` 目前没这个字段）。

### 8.3 VM 上下文结构（`ctx`，来自 `ref/FOMT-DOC-master/EventScripts.txt`，已逐项对上）

```
+000 word      初始化标志        +004 word   脚本代码地址
+008 word      当前偏移          +00C word   代码长度
+010 word      字符串表条目数    +014 word   字符串偏移表地址     ★ 0x021 用
+018 word      字符串数据地址    +01C/+020   JUMP 段               ★ 0x021 用
+024 word[100] 参数栈            +1B4 word   sp（= 首个空闲槽）
+1B8 word[100] 内存              +348 word   立即数重定位基址
+34C word      vtable            +350 word   GameData 指针
+354 word      子对象指针 -> +04 -> +A8 GameObject, +9C 等待状态,
                                  +AC TextBoxHandle, +B0 TextBoxCharExpander,
                                  +BC MusicPlayer, +E0 short, +E4 当前角色,
                                  +8C GameData（与 +350 同物）
```

**操作码最高位 `0x80` 是「立即数相对 +348 重定位」标志**（`op & 0x7F` 才是 id）。

### 8.4 ⚠ `functions.mary` 的编号在 0x1E 之后整体 +1 偏位

`ref/FOMT-DOC-master/tools/functions.mary` 是美版脚本函数表，**但它的编号从 `0x01E`
附近起比真实表大 1**。证据：

```
真实 0x021/0x022/0x023 = 显示文本三兄弟，速度常量依次 0x100 / 0x40 / 0
mary 却把它们记成 0x022/0x023/0x024
```

`0x002`–`0x015`（角色区段）mary 是**准的**（`0x00D` setActorAnim 直接对上）。
所以：**用 mary 查语义可以，用 mary 查编号不行**，一律以代码为准。

### 8.5 旧文档数字为何作废

```
          旧文档     实测     说明
不同 call   276      309      旧解析漏了 33 个
总调用     57,116   75,523    差 32%
0x03D       681     15,614    差 23 倍，直接影响排名
```

旧 Top 20 里除 `0x03D` 外**其余 19 行与实测逐位吻合**，所以不是解析器错，
而是那一行陈旧了（`0x03D` 因为走二级分派，计数口径容易算错）。

### 8.6 两个卡住的（一个已破，一个确认不可命名）

**`0x02C`（3,618 次）—— 已破解，见 §4：`talkShowName` 显示说话者名字**

关键在于实参不是数字而是**角色 id**，链路上有个名字表：

```
r0 = GameData + 0x1CD4
bl 0x809F874(基址, id)          ; 名字表查找
     0x0809F878  cmp r1,#42     ; 上界 43 项
     0x0809F89C  r0 = 0x08103D9C + id*8 ; ldr r0,[r0]
bl 0x8050BF4(TextBox, 名字串)
     -> 0x80508DC: 0x80D3330 是 strlen
        长度必须 1..12，然后每段最多 4 字符分 3 段写进文本框行结构
```

**名字表 `0x08103D9C`：43 项 × 8 字节**，已用 `hm.text.decode` 逐项解出，与
`Entities.txt` 的实体编号完全一致（1=莉莉雅 2=里克 3=珀布利 4=穆奇 … 36..42=七个精灵）；
`[0]`（主角）与 `[35]` 是空串，`0x809F874` 里对这两个 id 有特殊分支。

> ⚠ `0x80D3330` 是 **`strlen`**（4 字节对齐扫描 + `0xFEFEFEFF`/`0x80808080` 掩码）。
> 这个函数在别处也出现，认出来能省很多功夫。

**`0x08A` / `0x089`（867 + 459 次）—— 确认不可命名，别再挖**

```
sub = *(actor+0x14)     <- Entities.txt: +14 | word | vtable
fn  = *(sub + 0x38)     <- AbstractActor 虚表槽 +0x38
0x80D30CC(actor, arg, fn)
```

`Entities.txt` §「AbstractActor vtable layout」写明：

```
+34 | int  unk();   (default: returns 0)
+38 | void unk(??); (default: nullsub)     ← 基类即空实现
```

且文档列出的三个子类布局（`vtable_80EEA94` 从 +3C 起、`AbstractPlayerActor` 只有
+40/+64/+6C、`ScheduledActor` 只有 +3C）**都没有覆盖 +0x38**。原作者自己也只能写 `??`。
`0x08A` = `0x089(actor, 0)`。

**结论：没有语义可命名。** 按 §5.3 留空，不要为了凑数造一个 `actorVCall38`。

> 也试过直接读美版 `ref/fomt/fomt.gba` 的 `0x080EEDB8`（文档标的 AbstractActor 虚表），
> 结果是 ASCII 文本 —— 文档标的是 **MFOMTU** 地址，与 StanHash 那版布局不一致，此路不通。

**`0x02F` / `0x030` —— 已破解：设置 / 清除说话者立绘**

实参不是任意编号，而是**全局立绘表的 id（0..183）**，每个角色占一段连续区间。

```
门控：TextBox+0xAC 非空 且 *(GameData+0x2210) 的 bit2
0x8050BDC -> 0x8050864(TextBox, id)：
    先做范围检查（0x80AD758，模板 0x082B3AE0 首字 = 184，与实测上界 183 吻合）
    与缓存的 *(TextBox+0x1E0) 比较，不同才 0x804E5C8(TextBox+0x1E4, id) 并更新缓存
    最后置 byte[TextBox+0x1DC] 的 bit0|bit1
0x030 -> 0x8050BE8 -> 0x80508C8：做 byte[TextBox+0x1DC] &= ~1，即清 **bit0**
       （⚠ 曾误记为清 bit1。0x80508C8 的机器码是 movs r1,#2 / negs r1,r1 = 0xFFFFFFFE，
        清的是 bit0；~2 才会清 bit1，两者不同。2024 年改正）
```

**定性依据（纯统计，不依赖任何断点）**：对全 ROM 做
`push A; call 0x02F; push B; call 0x02C` 的**严格相邻**配对，得到 2,831 对后：

```
actor  2 ->   0..4      actor 17 -> 67..71     actor 36 -> 42..43
actor  3 ->   7..12     actor 19 -> 72..77     actor 37 -> 44..45
actor  4 -> 180..183    actor 20 -> 35..41     actor 40 -> 50..51
actor 13 -> 117..120    actor 21 -> 121..126   actor 42 -> 54..55
actor 25 ->  87..92     actor 28 ->  31..34
```

42 个角色的区间**互不重叠**，并集正好 `0..183` 共 **184** 项 —— 与模板首字的 184 吻合。
七个收获精灵（actor 36..42）各只有 **2** 种，普通村民 4~16 种。
这就是「每个角色若干种表情、共享一张全局立绘表」。

> ⚠ 上一版这一节曾把 0x80AD758 读成「返回 1」，据此推出 0x02F 是空操作 —— **那是错的**。
> 错因：把 `[sp+32]` 当成了模板的计数域，实际布局不是那样。教训是**统计证据优先于
> 单点反汇编猜测**：0..183 的实测上界 + 184 的模板首字 + 互不重叠的角色区间，
> 三件事一起指向立绘表，比纠结某个 `ldrh` 的偏移可靠得多。

### 8.7 角色/实体字段（`+0x20` 起）

```
+0x20 byte   朝向 facing          ★ 0x005 写 / 0x006 读
+0x22 u16    动画 id anim         ★ 0x00D 写
+0x02 u16    （未用）
+0x04 u16    地点 location        ★ 0x00F 写 0x234 = 不在地点 / 0x014 读
+0x08 word   X 坐标 Q16.16        ★ 0x003 读（asrs #16）
+0x0C word   Y 坐标 Q16.16        ★ 0x004 读
```

实体记录（`§10.7` 的 `base + 0x70 + 0x14*(id-1)`）里：`+08 好感度`、`+09 bit0-4 值 /
bit5 临时 / bit6 标志A / bit7 标志B`、`+0A bit0 标志C`。

动画更新链：`0x08031F2C`（写 facing）和 `0x08031F44`（写 anim）都会用
`u16[+0x22] + byte[+0x20]` 重算，再进 `0x08031F5C`。

### 8.8 文本框状态机（`ref/FOMT-DOC-master/TextBoxes.txt`+代码，已对上）

```
TextBox+0x008  状态：0=无框 1=打开中 2=关闭中 3=文本结束 4=推进中 5=等待输入 6=等待选择
TextBox+0x00C  byte  显示进度 0..8
TextBox+0x0EC  TextBoxInterpreter
                 +04 short 文本速度（0x100 = 每帧 1 字符）
                 +08 word  字符串指针
                 +0C word  TextBoxCharExpander
```

相关函数：`0x08050188` 置状态 2、`0x0805019C` 置状态 0、`0x080501B0` 写解释器并置状态 4。

VM 侧等待码（`*(obj+0x9C)`）：`0x0E` 开对话、`0x0F` 关对话、`0x10` 显示文本、
`0x15` 等待中、`0x16` 选定角色。

### 8.9 文件名里的地址 93% 是错的

`nm` 里 773 个名字含地址的符号，只有 52 个（6.7%）名字地址 == 实际地址。
**按地址定位必须走 nm 输出或 `data/generated/symbol_address_map.json`**，
`hm verify` 只校验「addr 处字节」，不校验「这个 addr 是不是那个符号」。

### 8.10 ⚠ handler 里的 `bl` 不一定会返回 —— 五个跳板函数

**读 handler 最容易犯的错：把 `bl XXX` 当普通调用然后接着往下读。**
实际上 handler 里大量 `bl` 是**尾返回**，后面的代码根本执行不到。

```
0x080451E6   无返回值路径的返回（最常见）
             r0=0; add sp,#64; pop {r3,r4,r5}; mov r8/r9/sl;
             pop {r4,r5,r6,r7}; pop {r1}; bx r1
             → 恢复分派器在入口 push 的寄存器后返回，**不回到调用者**

0x080412FE   另一条无返回值返回路径（多见于 0x010–0x03F 段）

0x08044DDA   有返回值：把 r2 写进 VM 栈后返回（「push 返回值」）

0x08043382   写 stack[sp] = r1、sp++，再走 0x080451E6
0x0804511C   同上，但值在 r4（push r4）
             → 这两个是「push 一个值并返回」，调用后同样**不返回**
```

**后果 1：看似贯穿的 switch 其实是互斥分支。**

`0x013`（`oppositeFacing`）四个 case 的身体在内存里首尾相连、中间没有 `b` 断开，
但每个 case 都以 `bl 0x08043382`（内含 tail return）结束，所以**不存在贯穿**，
后面同构的那几段是死代码。别被它骗到。

**后果 2：`bl 0x080451E6` 之后出现的东西多半属于下一个函数。**
数 handler 跨度时不要把它后面的代码算进来。

**判据**：上面五个地址出现在 `bl` 后面，就当 `return` 处理。

### 8.11 `GameData+0x1C2C` = 手持物品槽（已完全破解）

**5 个操作码、1,127 次调用**共用这一个记录：`0x03F`(759) / `0x040`(107) / `0x042`(97) /
`0x043`(86) / `0x041`(78)。已全部锚定。

**取址**：`rec = *(obj+0x8C) + 0x1C2C`（`*(obj+0x8C)` 即 GameData）。

**字段布局**：

```
rec+00  低 3 位 = 物品类别 kind (0..5)
rec+00  bit3    = 标志位
rec+02  u16     = 物品 ID（类别 5 用 0xFFFF 作空哨兵）
rec+03  sbyte   = 有符号字节（类别 0 会用到）
rec+04  sbyte   = 有符号字节（类别 0 会用到）
```

**决定性证据：两张物品名表**（`byte[rec+2]` 就是表的索引）

```
kind 0  表 0x080ED3D8  171 项 x 16 字节   id 上限 170
        羌普 / 马铃薯 / 黄瓜 / 草莓 / 包心菜 / 番茄 / 玉米 / 洋葱 / 南瓜 /
        菠萝 / 茄子 / 胡萝卜 / 地瓜 / 菠菜 / 青椒 / 普通品质的鸡蛋 ...
kind 1  表 0x080EF738   95 项 x 12 字节   id 上限 94
        月泪草 / 猫薄荷 / 青色奇幻草 / 红色奇幻草 / S型羊毛 ... X型羊毛 /
        S型毛线团 ...
越界时用默认项：kind0 -> 0x080E8ADC，kind1 -> 0x080E8AE8
```

**五个操作码**（全部 0 参）：

| 操作码 | 名字 | 推回 VM 栈的值 |
|---|---|---|
| `0x03F` | `heldItemInvalid` | 1 = ID 超出该类别有效范围 |
| `0x040` | `heldItemKind` | 类别 0..5；无有效物品时 **-1** |
| `0x041` | `heldItemFlag` | `byte[rec]` 的 bit3；无有效物品时 **0** |
| `0x042` | `heldItemIdCrop` | 物品 ID；要求类别 == 0，否则 **-1**；兜底 171 |
| `0x043` | `heldItemIdFlower` | 物品 ID；要求类别 == 1，否则 **-1**；兜底 95 |

**注意**：`0x042`/`0x043` **不带参数**，「查哪一类」是硬编码在操作码里的，
不是由实参选择。

**脚本侧独立旁证**（`call X; push K; cmp` 的 K 值分布）：

```
0x03F  K in {0,1}，1 占 332/340     -> 布尔判断
0x040  K in 0..4                    -> 与类别枚举比
0x041  K = 1（5 个站点）            -> 布尔判断
0x042  K in 6..165（38 个不同值）   -> 落在 kind0 的 0..170 值域
0x043  K in 24..94（16 个不同值）   -> 上限正好是 kind1 的 94
```

**「手持」这个定性的依据**：`functions.mary` 在对应位置写着 "is holding item?"；
结构上是单槽的 (类别, ID) 引用 + 空哨兵；重置函数 `0x0800F370` 的调用方之一
`0x0802D948` 前一句正好是 `bl 0x8008B74`（发音效），即「用掉物品后清槽」。

**可复用的方法**：当怀疑某字段是「某个 ID」时，去找它的**上界**，再按
`sBase + id*stride` 的形状找表，把表项第一个字当指针解出来 —— 名字一旦解出来，
整个字段的语义就自己浮现了。这次就是这么破的。

---

### 8.12 物品表条目字段图（`0x080ED3D8` / `0x080EF738`）

`0x1C2C` 手持槽的 ID 就索引这两张表。16 字节（kind 0）/ 12 字节（kind 1）条目里：

```
+00 word   名字字符串指针
+04 byte   bit0 = 某标志          （0x0800DD8C 读）
+05 sbyte  base 修正值 A          （0x0800DCE8: sbyte[entry+5] + sbyte[实例+1]）
+06 sbyte  base 修正值 B          （0x0800DD1C: sbyte[entry+6] + sbyte[实例+2]）
+08 u16    数值属性               （0x0800DCC0 读；越界兜底 428）
+0C word   另一条字符串/数据指针  （0x0800DDB4 读；空则兜底 0x080E8ACC）
越界默认项：kind0 -> 0x080E8ADC，kind1 -> 0x080E8AE8
```

实测样本（kind 0，前 12 项）：名字是 羌普 / 马铃薯 / 黄瓜 / 草莓 / 包心菜 / 番茄 /
玉米 / 洋葱 / 南瓜 / 菠萝 / 茄子 / 胡萝卜；`+5` 落在 3..5、`+6` 落在 -1..-2、
`+8` 是 84..457 的 u16。

`+05/+06/+08` 的确切含义（价格？体力？生长天数？）**尚未定**。
`+05/+06` 那两行的「sbyte[entry] + sbyte[实例]」形状强烈提示是**基础值 + 品质修正**，
但缺一样东西定性。

**一整族访问器**（每个都可能对应一个脚本操作码，值得继续挖）：

```
0x0800DC98  entry+0   名字指针
0x0800DCC0  u16[entry+8]
0x0800DCE8  sbyte[entry+5] + 实例[+1]
0x0800DD1C  sbyte[entry+6] + 实例[+2]
0x0800DD4C  实例[+1]
0x0800DD6C  实例[+2]
0x0800DD8C  entry+4 bit0
0x0800DDB4  entry+0C
0x0800DDEC  写 实例[+1] / 实例[+2]
```

已确认用法：`0x13B`(111 次) = `u16[item[id]+8]`（兜底 428），实测首参只有 {0,1,2}；
`0x047`/`0x048`/`0x049` 走 `0x0800EFE4` 把 `{标志, id, 实例[+1], 实例[+2]}` 拼成 4 字节。

---

### 8.13 VM 主循环（已定位）—— 操作码 `0x00..0x24` 的完整分派

`VM_PROGRESS4.md` §4 曾把「VM 主循环仍没定位到」列为阻塞项。**已解决。**

**解释器入口 `0x0803ED54`**（单步执行一条指令）：

```
803ED58:  r5 = ctx
803ED5A:  r1 = [r5, #8]              ; PC = 脚本内字节偏移
803ED5C:  bl 0x0803ECA4              ; r0 = byte[*(ctx+4) + pc] & 0x7F
803ED60:  cmp r0, #0x24              ; 共 37 个操作码
803ED64:  b.hi 0x0803F442            ; 越界 -> 返回 -1
803ED6A:  r0 += 0x0803ED74           ; 跳转表基址
803ED6E:  mov pc, r0                 ; 计算跳转
```

**返回码**：`0` = 继续、`2` = 脚本结束（`0x20 end`）、`-1` = 非法操作码。

**操作码实现表（基址 `0x0803ED74`，37 项，全部互不相同且已逐个反汇编核对）**

| 操作码 | 语义 | handler | 字节 |
|---|---|---|---|
| `0x00` | nop | `0x0803F296` | 1 |
| `0x01` | equ | `0x0803EE08` | 1 |
| `0x02` | add_equ | `0x0803EE3E` | 1 |
| `0x03` | sub_equ | `0x0803EE78` | 1 |
| `0x04` | mul_equ | `0x0803EEAE` | 1 |
| `0x05` | div_equ | `0x0803EEE8` | 1 |
| `0x06` | mod_equ | `0x0803EF2A` | 1 |
| `0x07` | add | `0x0803EF66` | 1 |
| `0x08` | sub | `0x0803EF92` | 1 |
| `0x09` | mul | `0x0803EFBE` | 1 |
| `0x0A` | div | `0x0803EFEA` | 1 |
| `0x0B` | mod | `0x0803F01C` | 1 |
| `0x0C` | and | `0x0803F054` | 1 |
| `0x0D` | or | `0x0803F08A` | 1 |
| `0x0E` | inc | `0x0803F0BC` | 1 |
| `0x0F` | dec | `0x0803F0D2` | 1 |
| `0x10` | neg | `0x0803F0E8` | 1 |
| `0x11` | not | `0x0803F0FE` | 1 |
| `0x12` | cmp | `0x0803F230` | 1 |
| `0x13` | pushv | `0x0803F11A` | 5 |
| `0x14` | popv | `0x0803F14C` | 5 |
| `0x15` | dup | `0x0803F17A` | 1 |
| `0x16` | disc | `0x0803F19E` | 1 |
| `0x17` | push32 | `0x0803F1B0` | 5 |
| `0x18` | jmp | `0x0803F29E` | 5 |
| `0x19` | blt | `0x0803F2AA` | 5 |
| `0x1A` | ble | `0x0803F2D0` | 5 |
| `0x1B` | beq | `0x0803F2F6` | 5 |
| `0x1C` | bne | `0x0803F31C` | 5 |
| `0x1D` | bge | `0x0803F342` | 5 |
| `0x1E` | bgt | `0x0803F368` | 5 |
| `0x1F` | jpi | `0x0803F38E` | 1 |
| `0x20` | end | `0x0803F3AA` | 1 |
| `0x21` | call | `0x0803F3B4` | 5 |
| `0x22` | push16 | `0x0803F1D8` | 3 |
| `0x23` | push8 | `0x0803F204` | 2 |
| `0x24` | switch | `0x0803F3D6` | 5 |

**注意 `hm/opcodes.py` 的尺寸表与这里完全一致** —— 但这次的依据是
**每个 handler 自己怎么推进 PC**，不是照抄美版文档：

```
push8  (0x23): 读 u8  -> pc += 2
push16 (0x22): 读 u16 -> pc += 3
push32 (0x17): 读 u32 -> pc += 5
jmp / blt..bgt / call / switch: pc += 5
其余全部: 走公共尾巴 0x0803F296，pc += 1
```

**五个操作数读取器（都处理 bit7 重定位）**

| 地址 | 作用 |
|---|---|
| `0x0803ECA4` | `opcode = byte[code + pc] & 0x7F` |
| `0x0803ECB0` | `byte[code + pc] >> 7` = 重定位标志 |
| `0x0803ECBC` | 读 u32 操作数；bit7 置位则 `+= *(ctx+0x348)` |
| `0x0803ECF8` | 读 u16 操作数，同上 |
| `0x0803ED28` | 读 u8 操作数，同上 |

这正是 `EventScripts.txt` 说的「`+07bit` 置位时立即数要加 `[+348]`」。

**`0x21 call` 的完整链路（闭合）**

```
803F3B8:  bl 0x0803ECBC          ; 读 4 字节 call id
803F3C0:  pc += 5
803F3C4:  r0 = ctx + 0x34C
803F3CA:  r0 = [r0]              ; *(ctx+0x34C) = vtable
803F3CC:  r2 = [r0, #0x10]       ; vtable[0x10] = usercommand
803F3D0:  bl 0x080D30CC(ctx, id, fn)
```

即 **`call id` -> `ctx->vtable[0x10]` -> `0x0803F550`（一级分派器）-> 表 `0x0803F578`**。
`EventScripts.txt` 记 `+34C = vtable`、vtable `+10 = int usercommand(int id)`，逐条吻合。
至此「字节码 -> 一级分派 -> handler -> 引擎函数」整条链全部打通。

**`0x12 cmp` 的操作数顺序（`hm show` 曾搞反过）**

`cmp` 的 handler 在 `0x0803F230`：

```
r6 = stack[sp-1]      ; 后压入的 B
r2 = stack[sp-2]      ; 先压入的 A
cmp r2, r6
    r2 > r6  -> 推 +1        ; A > B
    r2 < r6  -> 推 -1        ; A < B
    r2 == r6 -> 推  0        ; A == B
```

`blt`（`0x0803F2AA`）读栈顶 `cmp` 结果，**只有 `< 0` 才跳**：

```
r0 = stack[sp-1]
if (r0 >= 0) 跳过跳转
else pc = target
```

所以 **`push A; push B; cmp; blt` 表示「A < B 时跳」**，源码顺序就是 `A OP B`。

`hm show` 早期版本把这一条搞反了（注释写着 `push A; push B; cmp; bge 读作 B >= A`，
渲染成 `B >= A`），导致**所有大小比较方向都是反的**（等号因为对称看不出来）。
已修正为 `first OP second`，并在 `_cond_text` 里写明依据。

**`0x24 switch` 与文档逐字吻合**

```
803F3DA:  bl 0x0803ECBC          ; 读 4 字节下标
803F3DE:  r1 = [ctx, #32]        ; *(ctx+0x20) = JUMP+04
803F3E6:  r4 = r1 + [r1 + index*4]     ; 跳到该 switch 的数据块
803F3EC:  r0 = [r4]                    ; +00 = case count
803F3EE:  r6 = r4 + count*8 + 8        ; cases 数组末尾
803F418:  bl 0x080E0654(..., 8)        ; 按 8 字节条目二分查找
803F42A:  pc = [entry+4]               ; 命中 -> 跳
803F430:  if ([r4+4] > 0) pc = [r4+4]  ; 否则用默认偏移（<=0 时忽略）
803F43C:  else pc += 5
```

对照 `EventScripts.txt` 的「instruction 24」：`+00 case count`、`+04 default offset
（negative 则忽略）`、`+08 起 8 字节 (match, target) 数组、*sorted*（要二分）` ——
**每一项都对上，含「默认值为负则忽略」这条细节。**

**`0x16` 之谜已解**（`VM_PROGRESS4.md` §3 花了整节猜它）

```
803F1A2:  r1 = ctx + 0x1B4        ; &sp
803F1A4:  r0 = [r1]              ; sp
803F1A6:  if (sp == 0) -> 尾巴
803F1AA:  sp -= 1                ; 只减 sp，不读值
```

即**弹出并丢弃栈顶**，与 `hm/opcodes.py` 的名字 `disc` 一致。
`VM_PROGRESS4.md` 猜的「假设 B：结束本帧 / yield」**不成立**。

**bit7 重定位在真实脚本里从未使用（实测）**

扫全部 1328 个脚本、**355,800 条指令**（正好等于 `SKILL.md §8.2` 记的行数），
`op & 0x80` 置位的次数是 **0**。

```
=> hm disasm 的 & 0x7F 掩码是充分的；不必实现 +0x348 重定位
   若将来遇到 bit7 置位的脚本，才需要补上（目前是死代码）
```

**`0x18 jmp` 的语义**（顺手核对）：读 4 字节目标后**直接 `pc = target`**，
不再 `pc += 5` —— 因为跳转本身就是「消耗掉这条 5 字节指令」，两者等价。

---

### 8.14 二级系统函数（`call 0x03D` 的 590 个）—— 结构图谱

**入口**：`0x08045734(ctx, n)`，表 `0x0804575C`，590 项，每条都是 Thumb 代码。
handler 内 **`r2 = ctx`**（VM 上下文），且 **`GameData = *(ctx + 0x350)`**
（`movs r1,#212; lsls r1,#2` = 212×4 = 0x350 —— 这个偏移极易看错成 0x1A8）。

**使用分布是平的（重要结论，决定策略）**

```
call 0x03D 站点总数        15,614
590 个里真被脚本用过       567   （只有 23 个从未使用）
top 10  覆盖                22.3%
top 20  覆盖                30.2%
top 50  覆盖                41.3%
top 100 覆盖                53.1%
top 200 覆盖                72.5%
```

与一级 call id（top 20 覆盖 81%）完全不同 —— **这里没有「先啃 20 个就够」的捷径**，
是一个 567 项的长尾。

**但结构上有大量重复**：590 个只有 **342 种互异的指令骨架**（立即数掩码后比较）。
最大的族有 80 个成员。

**最大族的真正形状：`(GameData 偏移) × (位域)` 的笛卡尔积**

字面量给出字节偏移，共享 helper 给出取位方式。实例：

```
id=200  helper=0x0804878E (byte>>1)&3   字面量=0x2169
id=201  helper=0x080484DA (byte>>3)&3   字面量=0x2169
id=202  helper=0x0804848A (byte>>5)&3   字面量=0x2169
id=204  helper=0x0804878E (byte>>1)&3   字面量=0x216A   ← 同一组 helper，下一个字节
...
```

即 **`sys(n)` = 从 `GameData + 0x2169 .. 0x21AC` 取一个 2 位字段**。
网格（行 = 字节偏移，列 = 位位置，格 = 系统函数 id）：

| 偏移 | bit1 | bit3 | bit5 |
|---|---|---|---|
| `0x2169` | 200 | 201 | 202 |
| `0x216A` | 204 | 205 | 206 |
| `0x216C` | 212 | 213 | 214 |
| `0x216D` | 216 | 217 | 218 |
| `0x2171` | 226 | 227 | 228 |
| `0x2176` | – | 250 | 251 |
| `0x2177` | – | 254 | 255 |

**共享 helper 的取位公式**（`lsls #a ; lsrs #b` ⇒ 起点 `b-a`、宽度 `32-b`）

```
helper        字段                 使用者
0x08048D56   (ldrb >> 0) & 3         31
0x0804878E   (ldrb >> 1) & 3         30
0x08048C5E   (ldrb >> 2) & 3         30
0x08048C86   (ldrb >> 2) & 3         28
0x080484DA   (ldrb >> 3) & 3         31
0x08048C9E   (ldrb >> 4) & 3         29
0x0804848A   (ldrb >> 5) & 3         29
0x0804844E   (ldrh >> 7) & 3         13
0x08048D3E   (ldrb >> 0) & 3          9     ← 与 D56 位相同但行为不同，待查
0x08048CEE   (ldrb >> 0) & 1         10
0x08048D6E   (ldrb >> 2) & 1         12
0x08048D86   (ldrb >> 3) & 1         12
0x08048D9E   (ldrb >> 4) & 1         11
0x08048DEE   (ldrb >> 5) & 1         10
0x08048E06   (ldrb >> 6) & 1          8
```

**`GameData+0x2169..0x21AC` 是什么仍然不知道** —— 一个约 68 字节的打包区，
2 位字段与单 bit 标志混排。定名它需要找写入方（谁在改这些字段），
或动态观察。这一步做完，上面 ~230 个系统函数就能一次性命名。

#### 8.14.1 写入方：找到了，且不在 590 个 syscall 里

**先排除**：64 个 syscall 体内含 `strb`，但**没有一个**引用 `0x21xx` 字面量
—— 所以对这 590 个读者来说，**这块内存是只读的**。写方在引擎代码里。

**写方形态**：读-改-写 setter，基址同样取 `*(ctx+0x350)`：

```
08049880:  r0 = r7 + 0x350
08049882:  r2 = [r0]              ; GameData
08049884:  r0 = 0x219C            ; 字面量 = 字节偏移
08049886:  r2 = r2 + r0           ; GameData + 0x219C
0804988C:  r1 = r6 & 1
0804988E:  r1 <<= 4               ; 移到第 4 位
08049890:  r3 = ldrb [r2]
08049894:  r0 = ~16
08049896:  r0 &= r3               ; 清 bit4
08049898:  r0 |= r1               ; 写 bit4
0804989A:  strb r0, [r2]          ; 写回
```

即 **`setBit(GameData + 字节偏移, 位号, 值)`**。用「从 0x21xx 字面量往后 16 条内找
store」扫全 ROM，得到 **34 个写入点**，分布在 4 个函数里（起点启发式不完全可靠）：

```
0x080498xx 区段   写 0x219A(bit1) / 0x219C(bit4) / 0x21A1(bit2) / 0x219E 等
0x08054E44        写 0x219E
0x08064328        写 0x2164
0x080A5EF0        写 0x21A0
```

#### 8.14.2 这块内存到底是什么形状：**从 bit1 起的连续 2 位数组**

把每个读者的 (字节偏移, 位位置) 换算成绝对位，规律立刻显现：

| syscall | 字节 | 位 | 绝对位 | 条目 |
|---|---|---|---|---|
| 200 | `0x2169` | 1 | 1 | 0 |
| 201 | `0x2169` | 3 | 3 | 1 |
| 202 | `0x2169` | 5 | 5 | 2 |
| 204 | `0x216A` | 1 | 9 | 4 |
| 207 | `0x216A` | 7 | 15 | 7 |

条目 k 占**绝对位 `1+2k` .. `2+2k`** —— 即 `GameData+0x2169` 的 bit 0 不属于这个数组，
数组从 bit 1 开始、每项 2 位、**连续不按字节对齐**。

这解释了 helper 为什么要分两套：

```
(ldrb >> 1/3/5) & 3   处理不跨字节的
(ldrh >> 7) & 3       处理跨字节的 bit7-8 —— 必须读 u16 才能拿到第二字节的 bit0
```

**覆盖情况**：206 个读者落在这个数组上（153 个 2 位 + 52 个 1 位 + 1 个 3 位），
2 位条目覆盖 **索引 0..259，其中 150 个不同条目**；1 位读者落在绝对位 100..531。
说明这块区域**同一个内存被不同宽度的字段重叠解释**，是个混合位宽的打包区。

#### 8.14.3 顺带确认的两个结构

追写入方时用到 `0x0804524C`（最常用 syscall 的共享引擎），它把参数转发给：

```
0x0809C0CC(base, n)  =  u16[base+0x0C] == n      （相等测试，不是位测试）
0x0809C0E4(base, v)  =  u16[base+0x0C] = v
0x0809C0E8(base)     =  u16[base+0x0C] = 0xFFFF  （清空）
```

配合 `GameData+0x214C`（一个带 u16 @+0x0C 的结构）和 **`GameData+0x1CD4`**
—— 后者正是本文档早前独立确定的**实体数组基址**，构成交叉验证。

#### 8.14.4 参考文档交叉验证：结构对上了，语义文档也没有

`ref/FOMT-DOC-master/GameData.txt` 第 175 行有一个独立来源的结构表：

```
+2164 | some objet (size: $A0)          <-- 160 字节，覆盖 0x2164..0x2204
    +00       | word  | ?
    +0C       | short | ?
    +0E       | byte  | ?
    +0F       | byte  | ?
    +10+02bit | 2bit  | ?
    +10+07bit | 2bit  | ?
    +10+19bit | 2bit  | ?
    ...
    +14+01bit | 2bit  | ?      <-- 位位置 1,3,5,7,9,... 连续
    +14+03bit | 2bit  | ?
    +14+05bit | 2bit  | ?
    ...
    +14+31bit | 1bit  | ? (shares with next?)
    +18+00bit | 1bit  | ?
    ... this goes up to like 9C
+2204 | some object
+220C | byte[9] | ?
+2215 | byte[4] | ?
```

**三条独立印证**：

1. `+14+01bit / +14+03bit / +14+05bit ...` —— 奇数位上的 2 位字段、连续排布，
   与本文档从 helper（`lsls #a; lsrs #b`）反推出来的模式**逐条一致**。
   这证实 8.14.2 的「从 bit1 起的连续 2 位数组」判断不是巧合。
2. 对象范围 `0x2164..0x2204` 完整**包住**了实测的 `0x2169..0x21AC`。
   若按 `+14` 对齐，CN 版该对象基址约为 `0x2155`（比 US 文档的 `0x2164` 低 0x0F）。
3. `+220C byte[9]` 覆盖了 `0x2210` —— 正是早前独立确定的
   「立绘门控 `*(GameData+0x2210)` 的 bit2」（8.6 / 8.13 用过）。再次交叉验证。

**关键负面结论：文档里这个对象的每一个字段都标着 `?`。**
所以「这 260 个 2 位条目是什么」**在现有参考材料里也不存在答案** ——
不是漏查，而是这条信息本身缺失。

**由此对 `0x03D` 系统函数命名的现实判断**

其中约 230 个是该对象的字段读取器。由于字段语义缺失，它们**无法被有意义地命名**。
可行的只有两种：

```
A. 结构性命名，例如  syscall200 = getObj2164_0x2169_bit1
   诚实、可grep，但对读脚本的人没有帮助
B. 保持未命名，只在 catalog 里记录 (偏移, 位) 这一事实
   符合本文档 §5.3「宁可留 unknown，也不要错的 confirmed」
```

建议选 B，并把精力转向别处 —— 除非拿到新的上游来源
（日文版的存档编辑器文档、或动态分析）。

**工具**：`hm gen --only syscalls` 生成 `data/generated/syscalls.json`
（590 条：id / handler / span / helpers / literals / family / uses），
`hm gen --only syscalls --check` 可校验是否过期。

---

### 8.15 反编译完成度（以代码区为分母）

**代码 / rodata 分界：`0x080E4E80`**

```
0x08000000 .. 0x080E4E80   代码（含函数间夹带的字面量池）  937,600 字节
0x080E4E80 .. 0x08800000   rodata：地图 / 立绘 / 脚本 / 图块 / 音频
```

全 ROM 视角没有意义（97.% 是 rodata），**正确口径是代码区**。
实测该区间被链接段**完全覆盖、零空隙**，所以下面的比例是完备的。

**测量方法**

```
1. 解析 hmcn.map，取每个输出段的 (地址, 大小, 输入目标文件)
2. 与 0x08000000..0x080E4E80 求交
3. 分类目标文件：
     .cpp/.cc/.c              -> C++ 反编译
     .s 内容几乎全是 .incbin  -> 原始二进制（从 rom/HMCN_original.gba 拷贝）
     .s 是真指令              -> 手写汇编
```

**结果（分母 = 代码区 937,600 字节）**

| 生产方式 | 段数 | 字节 | 占比 |
|---|---:|---:|---:|
| **C++ 反编译** | 41 | 43,312 | **4.6%** |
| 手写汇编 | 14 | 142,620 | 15.2% |
| **原始二进制 incbin** | 17 | 751,668 | **80.2%** |

两种读法：

```
严格口径（只有 C/C++ 算反编译）  完成 4.6%   未完成 95.4%
宽口径（任何可编译源码都算）      完成 19.8%  未完成 80.2%
```

**函数计数视角**（MAPPING.csv 2,901 个已知函数，2,898 个在代码区内）

| 生产方式 | 函数数 | 占比 |
|---|---:|---:|
| C++ | 264 | 9.1% |
| 手写汇编 | 645 | 22.2% |
| 原始 incbin | 1,989 | 68.6% |

**已完成的 41 个 C++ 对象**（名字就是进度表）

```
farm  field  shipping_bin  tool_chest  fridge  shelf  record_player  farm_house
coop  barn  item  farmer  rucksack  rucksack_item  held_item
entity  entity_actor  npc_entity  script_engine
actor  animal  pet  livestock  barn_animal  dog  horse  chicken  cow  sheep
npc  bachelorette  harvest_sprite  m4a  interrupt  new  scene
```

注意 `held_item.o` 就是 §8.11 逆出来的手持物品槽；`script_engine.o` 覆盖
`0x0803EB08..0x0803F550`，正是 §8.13 还原的 VM 主循环所在的段。
即：**已经逆清楚的区域，有一部分已经写成了 C++**。

**关键区分：「已定位」不等于「已反编译」**

像 `cn_fill_043b`（302,872 字节、507 个符号）这样的段，函数已定位、有名字、
地址可用，但函数体仍是 `.incbin` 拷原始字节。

**本文档里的 VM 操作码命名、系统函数编目、立绘表 / 手持物品槽等结论属于
「标注」工作 —— 它们让剩下那 95.4% 变得可读可下手，但不产生可编译的 C，
不改变上面的比例。**

---

### 8.16 反编译落地流程（已端到端验证）

> 操作细节已整理进 `analysis/METHODOLOGY.md`（单一入口，含 `hm diff` 四类判读）。
> 本节保留当时的验证记录。


以 `0x080943C0..0x080943D8`（6 个 getter，24 字节）为例走通了一遍：
`make compare` → `hmcn.gba: OK`，ROM SHA1 未变。**首次尝试即字节一致。**

#### 工具链与目录（⚠ 两个坑）

```
编译器  vendor/agbcc/bin/agbcp.exe（C++） / old_agbcc.exe（C）
        CXXFLAGS := -g -mthumb-interwork -Wimplicit -Wparentheses -Werror -O2
                    -fhex-asm -fno-exceptions -fno-rtti -fvtable-thunks
后处理  vendor/align_sections.sh
链接    fomt_cn.lds（每个对象被钉死在精确地址）
```

**坑 1：源码树不在 `recon/fomt_cn/src/`。**
Makefile 里 `ROM_DIR := ../..`，所以真正参与编译的是：

```
D:/Gba/src/*.cc        <- 写这里
D:/Gba/include/*.hh    <- 头文件写这里
```

`recon/fomt_cn/src/*.cpp`（47 个）是**旧副本**，不参与构建。别改错地方。

**坑 2：MAPPING.csv 和 assets 里的符号名用的是参考工程（Stan 美版）地址，
不是我们的地址。** 偏差逐区漂移（示例：我们的 `0x0800F170` 叫 `func_0800F190`，
偏 0x20；我们的 `0x080943C0` 叫 `func_080948FC`，偏 0x53C）。
**永远按地址定位，不要按名字里的数字反推地址。**

#### 六步流程

**1. 选目标**：在某个 `assets/cn_fill_*.s` 里找函数。`cn_fill_043b.s` 是
**按函数切分**的（512 条 `.incbin`，每条一个函数）；`cn_fill_043a1.s` 则是
大块（第一条就 0x5CA8 字节），需要自己找边界。

**2. 写源码**：`src/<name>.cc`，结构体可以就地定义。风格参考
`src/code_0800BC58.cc`：成员函数 + `EC <C 符号名>() ALIAS(<mangled>)` 导出。

**3. 切 assets**：删掉该函数的
`.global LABEL / .thumb_func / LABEL: / .incbin ..., OFF, LEN` 四行块，
并在**下一个** label 前插入续接段：

```
	.section .cn_fill_043b2,"a",%progbits
```

**4. 切 lds**：在原来的 fill 行之后加两行（对象段 + 续接段）：

```
  .cn_obj_043c 0x080943C0 : { */src/code_080943C0.o(.text) }
  .cn_fill_043b2 0x080943D8 : { *(.cn_fill_043b2) }
```

**5. 加 Makefile**：把 `$(BUILD)/src/<name>.o` 加进 `EXTRA_OBJS`。

**6. 验证**：`make compare` 必须输出 `hmcn.gba: OK`。
`HMCN_original.gba` 的 SHA1 必须仍是 `12671948…`。

#### 关键约束

```
对象内函数顺序必须与地址顺序一致 —— lds 把整个 .text 钉在一个地址上
-Werror 是开的，警告即失败
C++ 必须用 agbcc 编译到逐字节相同，不是"语义等价"就行
```

#### 本次落地内容

```
新增  D:/Gba/src/code_080943C0.cc        6 个 getter（24 字节）
改动  assets/cn_fill_043b.s              删 6 个 incbin 块，加 .cn_fill_043b2
改动  fomt_cn.lds                        加 .cn_obj_043c + .cn_fill_043b2
改动  Makefile                           EXTRA_OBJS += code_080943C0.o
```

#### 批量化的现实：没有捷径（实测）

曾以为 `cn_fill_043b` 里「176 个 ≤0x40 字节的小函数」是模式单一、可以批量切的。
**实测否定**：

```
506 个函数里 <=0x40 的          176 个
这 176 个的指令序列骨架          168 种（176 个里 168 个互不相同）
真正平凡的（1-2 条指令 + bx lr）  6 个，共 24 字节
```

即在 302,872 字节里，能靠「模式匹配批量生成」的只有 **24 字节**。
其余小函数都带虚表调用、`bl 0x080D30CC/0x080D30C8` 间接调用、结构体多级访问，
每个都要单独读、单独写。

**结论：反编译只能逐函数推进，没有批量捷径。** 这也解释了为什么 4.6% 是
一个需要以「几百个会话」计的工程量。

#### 真正的瓶颈是「让 agbcc 生成同样的字节」，不是「看懂代码」

实测案例：`0x080508C8`（20 字节）。机器码是

```
movs r1,#0xEE / lsls r1,#1  -> r1 = 0x1DC
adds r0,r0,r1               -> &self->flags
ldrb r2,[r0]
movs r1,#2 / negs r1,r1     -> r1 = 0xFFFFFFFE   ← 关键
ands r1,r2
strb r1,[r0]                ; bx lr
```

语义一眼就懂：`self->flags &= ~1`（清 bit0）。但把这个写成 C++ 后 agbcc 输出的是

```
mov r1, #0xfe ; and r1, r1, r2     ← 4 字节，不是 6 字节
```

因为它把 `~1` 折叠成了常量 0xFE，而原文是**在运行时做取负**（`movs #2; negs`）。
试过 `&= ~2`、`&= ~1` 都折叠。要复现 `negs`，取负的操作数必须对编译器不透明 ——
这一条至今没找到对应的 C 写法。

**结论：反编译的工作量主要不在"读懂"，而在"让编译器吐出同样的字节"。**
每个函数都可能卡在这种 1-2 条指令的差异上，需要反复试写 + 比对。
这也解释了为什么 §8.15 的 4.6% 推进得慢。

**另外，这个案例顺带纠出一个真错误**：`0x030`（`0x80508C8`）清的是 **bit0** 不是 bit1。
`negs(2)` = 0xFFFFFFFE；`~2` = 0xFFFFFFFD。已修正 calls.json 与本文档，`hm verify` 仍 56 ok。

#### 一个顺带的强验证

`held_item.cpp` 里的 `func_0800F190`（我们的 `0x0800F170`）与 §8.11 手工逆出的
手持物品槽判定**逐条吻合**：

```cpp
case KIND_FOOD:    return self->inner.food.id >= FOOD_NONE;      // >= 171
case KIND_ARTICLE: return self->inner.article.id >= ARTICLE_NONE; // >= 95
case KIND_2:       return false;
case KIND_3:       return self->inner.unk_k3.id >= 8;
case KIND_4:       return false;
case KIND_5:       return self->inner.unk_k5_02 == 0xFFFF;
```

即 **kind 0 = FOOD（食物）、kind 1 = ARTICLE（收藏品/加工品）** ——
补上了 §8.11 当时只能靠统计推断的那一环。

---

## §9 提交前自检清单

```
[ ] make compare 输出 OK（不是靠旧 build/）
[ ] hm verify exit 0
[ ] 改过 generated/ 的话跑过对应 --check
[ ] 新增锚点的 note 能逐条对上指令
[ ] 新增锚点的 addr 是「能独立支撑结论的最短指令序列」起点
[ ] args 有 handler 弹参数个数 与 脚本侧 push 个数 双验证
[ ] 没有手改 generated/
[ ] 没有把 .incbin 指回 HMCN.gba
[ ] 中文输出设了 PYTHONIOENCODING=utf-8
```
