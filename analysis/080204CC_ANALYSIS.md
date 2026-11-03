# func_080204CC 结构分析（Dog 的每帧更新）

> 对象 `code_entities`，对象内偏移 **0x46C..0x10AC**（3,136 字节）。
> `.s` 里的标签地址是美国版地址，减 `0x08020060` 才是对象内偏移。
> 分析脚本与原始汇编片段：`analysis/tmp_mig2/fn_080204CC.s`。

## 1. 一句话结论

这是 **`Dog::Update()`**（或 `DayUpdate`）类的大型 AI 更新函数：
先做地图查询和碰撞区域构建，然后 `switch (dog->unk_20)` 分 7 个状态处理，
最后统一应用速度/位移。

- 158 个基本块，**没有循环**（无回边），只有大量前向分支。
- 有 **1 个跳转表**（switch，7 项），没有其他间接跳转。
- 栈帧 **0xFC 字节**，局部变量 20 多个。

## 2. 控制流分区

| 区间（对象内偏移） | 内容 |
|---|---|
| `0x46C–0x4B8` | 序言：`sub sp,#0xFC`；取 `game_object`、`dog`、`growth_stage`、`map`；`game_object->vfunc_34(map)` 得到 `UnkMap`（栈 +0x08）；`self->GetBox()`（栈 +0x7C）；算 `(map<=8) && (growth==1)` |
| `0x4B8–0x54A` | 用上一步的布尔值算搜索区域的宽/高（栈 +0xE0/+0xE4） |
| `0x54A–0x5B8` | 构造 **SearchArea 模板**（栈 +0x48，0x34 字节），`memcpy` 到栈 +0x14；`area.width/height` 等 |
| `0x5B8–0x6EE` | 取 `game_object->vfunc_40(0)` / `vfunc_40(0x4A)`（两只实体）；对它们各做一次 `func_080ABA90(&area, &their_box, flag)`；设置动画；处理 `dog->state==5` 的拾取/放下逻辑 |
| `0x6EE–0x846` | 预开关段：`dog->state==5` 时的移动量限制（用 `func_080AB85C/8D0/948/9C4` 夹取），更新 `self->+0x3C/+0x3E`，播动画 |
| `0x846` | **switch 派发**：`switch (dog->unk_20) { case 0..6 }` |
| `0x854–0x870` | 跳转表（7 个 `.4byte`），基数 `.L080208B4` |
| `0x870–0x9F4` | case 0 |
| `0x9F4–0xAD8` | case 1 |
| `0xAD8–0xBB4` | case 2 |
| `0xBB4–0xCD8` | case 3 |
| `0xCD8–0xD84` | case 4 |
| `0xD84–0xEAC` | case 5 |
| `0xEAC–0xFE4` | case 6 |
| `0x1040–0x10AC` | 公共尾：应用速度、速度夹取、把位置写回 `dog` 关联的实体 |

### switch 表

```
0x846  lsls r0,r0,#2
0x848  ldr  r1,=table
0x84A  adds r0,r0,r1
0x84C  ldr  r0,[r0]
0x84E  mov  pc,r0
0x854  .4byte 0x870  case 0
0x858  .4byte 0x9F4  case 1
0x85C  .4byte 0xAD8  case 2
0x860  .4byte 0xBB4  case 3
0x864  .4byte 0xCD8  case 4
0x868  .4byte 0xD84  case 5
0x86C  .4byte 0xEAC  case 6
```

`dog->unk_20` 即 `Dog::unk_20`（`include/dog.hh` +0x20），0..6 共 7 个状态。

## 3. 栈帧地图（0xFC）

| 偏移 | 大小 | 内容 |
|---|---|---|
| `+0x00` | 4 | 调用第 5 个参数的传出槽（`str r0,[sp]`） |
| `+0x08` | 0x0C | `UnkMap`，`game_object->vfunc_34(map)` 的返回值 |
| `+0x14` | 0x34 | **SearchArea**（实际使用的搜索区域） |
| `+0x48` | 0x34 | 同一结构的模板，构造后 `memcpy` 到 +0x14 |
| `+0x7C` | 8 | `self->GetBox()` 的结果（Box） |
| `+0x84` / `+0x8C` / `+0x94` / `+0x9C` / `+0xA4` | 8 × 5 | 其他实体的 Box（`vfunc_40(0)`、`vfunc_40(0x4A)`、`vfunc_40(0x4B)` 等） |
| `+0xAC` … `+0xD4` | 4 × 11 | 11 个 `UnkBarnAnimal2C` 临时参数（每个 case 一个，经 `method_0809BB48` 传给 `Dog`） |
| `+0xD8` | 4 | `self->game_object` |
| `+0xDC` | 4 | `self->location_map` |
| `+0xE0` / `+0xE4` | 4 / 4 | 搜索区域宽 / 高 |
| `+0xE8` | 4 | `vfunc_40(0x4B)` 找到的实体（case 5 用） |
| `+0xEC` / `+0xF0` | 4 / 4 | 上一帧的 x / y（`self->+0x3C/+0x3E`） |
| `+0xF4` | 4 | case 4 的临时值 |
| `+0xF8` | 4 | `&self->unk_40`（bool 指针） |

合计：4（传出槽）+ 4（对齐空隙）+ 12 + 52 + 52 + 48 + 44 + 36 = 252 = **0xFC**，与 `sub sp,#0xFC` 完全对上。
也就是说整个帧已经被完整枚举，下一步只剩"声明顺序/类型"的校准。

### SearchArea（0x34 字节，从 +0x48 的构造反推）

```cpp
struct SearchArea
{
    /* +00 */ i32 x1, y1, x2, y2;   // 四个 32 位值：0x21, -0x21, -0x21, 0x21
    /* +10 */ u8  flag;             // 只按字节访问
    /* +11 */ STRUCT_PAD(0x11, 0x14);
    /* +14 */ UnkMap map;           // 12 字节
    /* +20 */ i32 x;                // 来自 GetBox().x1
    /* +24 */ i32 y;                // 来自 GetBox().y1
    /* +28 */ i32 unk_28;           // 固定 0x20
    /* +2C */ i32 w;
    /* +30 */ i32 h;
};
```


## 3.5 七个 case 的语义（读完整个函数后的归纳）

前置：函数开头算出 `area`（搜索区域）和 `found`，然后按 `dog->unk_20` 分派。
case 之间大量复用两种"定时器"字段：`dog->unk_24.a.unk_00`（16 位倒计时）、
`dog->unk_24.a.unk_02`（7 位标志）、`dog->unk_24.a.unk_03`（8 位计数）。

| case | 偏移 | 行为 |
|---|---|---|
| 0 | `0x870` | 倒计时为 0 时进入：用 `area` 夹取 `self->x_speed/y_speed`；若没被抱起且 `func_08020130(self)` 为真，按地图/成长阶段查 `gUnk_080F0838` 表算下一个动作间隔（`0x68` 与 `0x34` 两档），用 `func_080AB788` 取随机延迟，播动画；否则写 `func_080200C4(self,0xA9)` + `method_0809BB9C` |
| 1 | `0x9F4` | 两个倒计时各自递减；被抱起时直接写回；否则若 `found` 实体在同地图且距离 ≤ `0xF`，`func_080ABC40` + 播动画 2 + 随机延迟；否则写 `0xB0` 参数并 `method_0809BB48` |
| 2 | `0xAD8` | 递减 `unk_00`/`unk_02` 中的计数器；被抱起写回；否则 `vfunc_40(0x2D)` 找实体、算距离（`0xF`），命中则 `func_080ABC40`，否则 `func_080ABE58`；更新 `unk_02/unk_03` 位域 |
| 3 | `0xBB4` | 递减两个计时；被抱起写回；`vfunc_40(0x4B)` 找实体，距离 ≤ `7` 时 `func_080ABC40` + 动画 2；否则 `func_080323C8` + `method_0809BB80` |
| 4 | `0xCD8` | `vfunc_40(0x4B)`；同地图且计时为 0 时：`func_080200C4(self,0xA9)`、用 `Animal::GetAffection` 算 `0xF0 + affection*.../0xFB`、`method_0809BB8C`、播动画、`func_08038374`；否则 `method_0809BB48` |
| 5 | `0xD84` | `vfunc_40(0x4B)`；递减计时；距离 ≤ `0xF` 时 `func_080ABC40` + `func_08038398` + 动画 2；否则 `func_080212C0` + `method_0809BB48` |
| 6 | `0xEAC` | `vfunc_40(0x2D)`（宠物目标）；按 `unk_02` 分两支：一支比较距离后 `func_080ABC40`；另一支检查 `vfunc_44`/`vfunc_80`，用 `Pet::GetAdequacy` 与随机数决定 `method_0809BB48`；命中时播动画 0xB 并写 `dog->unk_24.a.unk_00 = 0x24` |

公共尾（`0x1040`）：
- 若 `self->x_speed_q16` 或 `y_speed_q16` 非 0，且（地图是 2 或 `game_object->vfunc_14()` 等于当前地图），
  调 `func_08020170(self, self->unk_40 ? 0 : &area)` 应用位移；
- 若 `dog->unk_20 == 5` 且 `found` 在同地图，把 `self->x_q16/y_q16` 写回 `found->+8/+0xC`。

## 3.6 翻译顺序（建议按此写）

1. 序言（`0x46C–0x5B8`）：局部变量声明 + `area/tmpl` 构造 + `memcpy`。
2. `0x5B8–0x6EE`：`self->unk_40 && self->unk_24 == 0` 的"被抱起"分支。
3. `0x6EE–0x846`：`found` 查找 + 预开关段。
4. switch 派发 + 7 个 case。
5. 公共尾。

每段写完都保留完整的局部变量声明（否则帧会变小），最后一次性比对。

## 4. 调用的外部函数

| 符号 | 推测用途 |
|---|---|
| `GetGrowthStage__C3Dog` | `dog->GetGrowthStage()`，返回 0/1 |
| `func_08020130` | 本对象，判断"能否做某事"（布尔） |
| `func_08020170` | 本对象，位置夹取（已转 C++） |
| `func_080200C4` | 本对象，选实体并做某事（已转 C++） |
| `func_080211E4` | 设置动画：`(self, anim, facing)` |
| `func_08021264` | 取动画 id：`(self)` |
| `func_080212C0` | 动物状态刷新 |
| `func_080ABA90` | 把 Box 注册进 SearchArea：`(SearchArea*, Box const*, u32)` |
| `func_080ABC40` | SearchArea 查询，返回实体：`(?, ?, ?, ?, ?, SearchArea*)`（第 6 个参数走栈） |
| `func_080AB85C/8D0/948/9C4` | 四方向的速度/边界夹取（`func_08020170` 里也用到） |
| `func_080AB788` | 随机数/延迟：`func_080AB788(n)`，返回值被用作帧计数 |
| `func_080AB7A4` / `func_080AB82C` / `func_080ABE58` | 音效/粒子/杂项 |
| `func_08038374` / `func_08038398` | 与实体的交互（拾取/喂食） |
| `method_0809BB48/80/8C/9C` | `Dog` 的数据设置（`UnkBarnAnimal2C` 系列） |
| `memcpy` / `__udivsi3` | 结构体拷贝 / 除法 |

## 5. 为什么不能像前 9 个函数那样"前缀推进"

前 9 个函数都是"从头往上堆、每加一个函数就比一次前缀"。这个函数不行：

1. **栈帧大小是全函数决定的。** 第一条指令就是 `sub sp, #0xFC`，
   只要少一个局部变量，帧就不是 0xFC，后面所有 `[sp, #N]` 全部错位。
2. **局部变量布局也是全函数决定的。** `sp+0xD8` 是 `game_object`、
   `sp+0x14` 是 SearchArea……这些偏移必须靠"声明顺序 + 类型"整体复现。
3. 因此必须**先把整个 0xFC 帧重建出来，再一次性写完整函数**，
   然后对整函数做 diff（而不是前缀）。中途任何"写一半"都编不出可比的字节。

## 6. 推进顺序（第 1 步已完成）

1. **帧复现实验：已完成**。见 `analysis/tmp_mig2/draft_080204CC.cc` 与
   `src/_scratch_frame.cc`（临时实验文件，最后要删）。
   - 结论：GCC 按**声明顺序**从低地址往高地址分配；声明
     `map, area, tmpl, b0..b5, p0..p10, game_object, map_id, w, h, found, prev_x, prev_y, tmp, flag`
     后，所有偏移与参考完全一致：
     `map=+0x08, area=+0x14, tmpl=+0x48, b0=+0x7C, p0=+0xAC, game_object=+0xD8`。
   - 帧大小：本实验因为人工加了 28 个 `sink()` 调用，多出 4 字节溢出槽
     （`sub sp,#0x100`）。原函数只多 8 字节传出区，应为 `0xFC`。
     去掉这些人工调用、按真实逻辑写之后即可对上。
   - 注意：传出区 8 字节对应 `func_080ABC40` 的 6 个参数（第 5、6 个走栈，
     代码里的 `str r0,[sp]` / `str r0,[sp,#4]` 就是它们）。
2. **按分区翻译**：序言 → 预开关段 → 7 个 case → 公共尾。
   每段语义都可从汇编直接读出（本文件的第 2、4 节已给出骨架）。
3. **整函数 diff**：用 `analysis/ce_check.py` 做整函数比对（不是前缀），
   按第一个差异逐条修。
4. **验收**：加进 `placements.txt` 之前，必须 `make compare` 仍然 OK；
   加进去之后，`code_entities` 就从 `cn:` 汇编变成纯 C++ 对象。

## 7. 风险

- 7 个 case 里大量重复的"夹取 + 写回"模式，寄存器分配对写法极敏感；
  预计每个 case 要 10–30 次试写。
- 结构体 `SearchArea` 的字段类型（i32 vs i16）若猜错，整段偏移全错。
- `func_080ABC40` 有 6 个参数（第 6 个走栈），签名必须完全一致。
- 该函数没有被其他对象 `bl`，只可能通过 vtable 或函数指针调用，
  所以符号名不影响链接；但一旦放进 placement，符号名必须与 `.s` 的
  `func_080204CC` 一致。

## 8. 现有可用工具

```bash
# 整对象前缀比对（前 9 个函数仍然有效）
python analysis/ce_check.py 32

# 本函数汇编（已抽出）
analysis/tmp_mig2/fn_080204CC.s
```

---

## 9. 第二轮（2026-10-24 02:00–02:40）：帧压到 0xFC，并找到真正的布局规律

第二轮把草稿从"帧 0x12C / 首差 +0x0A"推进到
**"帧 0xFC / 长度 3136（与参考相同）/ 首差 +0x0C"**。核心是推翻上一轮
"把 Box、p 结构体、临时都声明在函数顶部"的写法。

### 9.1 结论：栈槽不是按"声明顺序"排的，而是按"展开点"排的

GCC 只会为**聚合类型**和**取过地址**的局部变量在声明点立刻分槽；
标量局部量先拿伪寄存器，只有 reload 溢出时才在帧尾拿槽。所以聚合量的槽位
= 源码里声明出现的先后；标量的槽位 = 寄存器分配器决定溢出谁。

参考函数的帧正好是：

| 偏移 | 大小 | 来源 |
|---|---|---|
| +0x00 | 8 | 传出参数区（func_080ABC40 第 5、6 个参数） |
| +0x08 | 12 | UnkMap map = game_object->vfunc_34(map_id); |
| +0x14 | 52 | SearchArea area; |
| +0x48 | 52 | SearchArea tmpl; |
| +0x7C | 8 | Box b0 = self->GetBox(); |
| +0x84 | 8 | **编译器临时**：被抱起分支里 b0 = self->GetBox() 的返回缓冲 |
| +0x8C/0x94 | 8+8 | 被抱起分支两个 if 里各自声明的 Box box |
| +0x9C/0xA4 | 8+8 | 非抱起分支两个 if 里各自声明的 Box box |
| +0xAC..+0xD4 | 44 | 10 个 UnkBarnAnimal2C（case 4 那个是 8 字节的 _x2） |
| +0xD8..+0xF8 | 36 | 9 个标量溢出槽 |

关键点：

1. **map 必须写成带初始化的声明** UnkMap map = game_object->vfunc_34(map_id);
   写成 UnkMap map; map = ...; 会先要一个 12 字节临时再拷贝（多 12 字节槽）。
   同理 Box b0 = self->GetBox(); 必须带初始化，否则多一个 8 字节临时。
2. **area（被叫用）的初始化直接写目标**，但**被抱起分支里**是先建 tmpl
   再 area = tmpl（memcpy(sp+0x14, sp+0x48, 0x34)）——参考就是这样。
3. **Box 是"每个 if 块内声明一次"**：4 处各拿一个独立槽
   （0x8C/0x94/0x9C/0xA4），不要声明在函数顶部。
4. **p 结构体（10 个）也是就地声明**，顺序按 case 出现顺序，
   case 4 的那个必须是 UnkBarnAnimal2C_x2（8 字节），否则后续偏移全错。
5. **SearchArea 的 +0x20 是 Box box; 而不是 i32 x, y;** —— 参考的 InitArea
   对这一段是 8 字节整体拷贝（ldr/ldr/str/str），写成两个 i32 赋值会变成 ldrsh。
   +0x10..+0x13 是**四个** flag（flag_10..flag_13），不是两个 + padding。

按以上改写后，0x14…0xD4 的**每一个**槽位都与参考相同
（用 analysis/tmp_mig2/spills.py 核对偏移集合）。

### 9.2 溢出槽（+0xD8 起，9 个）

参考的 9 个溢出槽按顺序是：
game_object, map_id, w, h, found, prev_x, prev_y, <case5 的 ex>, flag。
它们是**分配器**定的，不能直接写；但源码形态对上后会自然收敛。
本轮做到"槽位数正好 9、帧正好 0xFC"，但槽的归属/顺序还没对上。

### 9.3 已经把长度对齐的改写（重要，别回退）

- **i32 vx, vy; 必须存在**：vx = self->x_speed_q16; vy = self->y_speed_q16;
  在 0x748 段一开始赋值。参考把这俩 CSE 进 r8/r7（ldr r4,[r6,#0x18] 只做一次）。
  写成到处 self->x_speed_q16 会让长度短 120 字节。
  （因为后面有 goto，vx/vy 只能声明在函数顶部再赋值；就地
   i32 vx = ...; 会报 "jump to label crosses initialization"。）
- **bool wide = false; if (map_id <= 8 && growth == 1) wide = true;**
  比 bool wide = map_id <= 8 && growth == 1; 多对齐 46 字节。
- **iabs() 内联函数**：if (iabs(ex - sx) <= 0xF && iabs(ey - sy) <= 0xF)、
  if (iabs(bx - sx) > 0xF)。写成 a > 0xF || a < -0xF 会被 GCC 折成
  add #0xF / cmp #0x1E / bhi，与参考的 subs/cmp0/bge/rsbs 不同。
- pX.unk_00 是 **u16**、pX.unk_02 是 **u8**：参考里 0xB4 写的是 unk_00
  （orrs r0, 0xb4），0 写的是 unk_02（ands 0xFF00FFFF）。上一轮的草稿写反了。
- func_080211E4(self, <index>, facing)：case 0 里参考传的是 func_080AB82C
  的**下标**，不是延迟值。

### 9.4 当前状态与下一步

    ours 3136 / ref 3136
    first diff +0x0C
      ours ... bf b0 07 1c 38 68 ...   (adds r7, r0, #0 -> self 在 r7)
      ref  ... bf b0 06 1c 30 68 ...   (adds r6, r0, #0 -> self 在 r6)

- 帧：**0xFC OK**，长度 **3136 OK**，前 12 字节（序言）完全一致。
- 唯一的系统性差异是**寄存器**：参考 self->r6, e1->r7, r8 空出来存 h2；
  我方 self->r7, e1->r8（h2 因此溢出到 0xE8）。整条链就差这一档。
- 只要 self 落回 r6，后面大量 [r6,..] / [r7,..] 的差异会一起消失。
  试过但**无效**的：改 map_id 为 i16/i32/u16、growth 为枚举、
  e0/e1 改 AEntity *、flag 改 u8 *、把 && 写成 !(a && b)。
- 建议下一步：从"e1 为什么拿 r8 而不是 r7"入手（参考里 e1 只被用 3 次，
  却拿了 r7 这个 callee-saved 寄存器）；或者先逐段把 case 体对齐，
  等整函数都对上后寄存器分配自然会收敛。

### 9.5 工具

    python analysis/dogc.py 40              # 编译 + 打印首差附近的双份反汇编
    python analysis/tmp_mig2/ndiff.py 2 10  # 归一化指令级 diff
    python analysis/tmp_mig2/build.py       # hdr.txt + body.txt -> dog_update.cc
    python analysis/tmp_mig2/spills.py      # 列出所有 [sp,#off] 偏移，核对槽位

---

## 10. 第三轮（02:40–）：把长度重新压回 3136，`self` 落回 r6

第二轮末尾的草稿虽然帧对、长度对，但 `self` 在 r7。第三轮找到两个**真结构错误**，
修完之后 `self` 落回 r6、长度仍然是 3136，帧掉到 0xF8（少一个溢出槽）。

### 10.1 被抱起分支的 `b0` 是**重新赋值**，不是新声明

参考在被抱起分支里是：

    b0 = self->GetBox();          // 先存到 +0x84 的临时，再整体拷到 +0x7C 的 b0
    InitArea(&tmpl, map, b0, b0.x2 - b0.x1 + 0x10, b0.y2 - b0.y1 + 0x10);
    area = tmpl;

对应的汇编：`add r4,sp,#0x84 ... bl` → `ldr r0,[r4]; ldr r1,[r4,#4]; str r0,[sp,#0x7c]; str r1,[sp,#0x80]`。
所以：**函数顶部**是 `Box b0 = self->GetBox();`（带初始化，直接写 +0x7C），
**分支里**是 `b0 = self->GetBox();`（普通赋值，走 +0x84 临时）。
写成分支里新声明一个 `Box box` 会少掉那次 8 字节拷贝，整体错位。

### 10.2 case 0 的四个方向判定**没有** `!hit` 前置判断

参考在四个块之间不做 `if (hit)` 判断，而是每个块命中就 `bgt` 跳到同一个
"hit = 1" 汇合点：

    if (vx < 0) { ...; if (areas.x2 > -0x10) hit = true; }
    if (vx > 0) { ...; if (areas.y2 >  0xF ) hit = true; }
    if (vy < 0) { ...; if (areas.y1 > -0x10) hit = true; }
    if (vy > 0) { ...; if (areas.x1 >  0xF ) hit = true; }

上一版写成 `if (!hit && vx > 0)`，会多出 `cmp/movs/bne` 三连，长度多 12 字节。

### 10.3 当前状态

    ours 3136 / ref 3136        (长度 OK)
    first diff +0x0A            (只剩 sub sp 的立即数 0xF8 vs 0xFC)
    adds r6, r0, #0            (self -> r6 OK)
    mov r8/sb 交换：参考 r8=&b0、sb=e0；我方 sb=&b0、r8=e0

- 溢出槽：我方 8 个（go, map_id, w, h, prev_x, prev_y, found, flag），
  参考 9 个 —— 差的正是 **case 5 的 ex**（参考里它被溢出到 +0xF4）。
  也就是：等 case 5 的结构写对，帧会自然回到 0xFC。
- 还差的系统性项：
  1. `&b0` 与 `e0` 在 r8/sb 之间正好互换（分配顺序差异）；
  2. `wide` 的 `&&` 展开：参考把 `(map_id <= 8)` 物质化到 r0 再测，
     我方直接折叠成分支链；参考用 `bgt`（有符号）我方用 `bhi`。
     原因很可能是参考的 map_id 在 gcc 眼里不是"已知非负"，值得试
     `i32 map_id = (i32)self->location_map;` 之类；
  3. case 5 代码结构还没对（那 8 条 insert + 5 条 delete 的 hunk）。

---

## 11. 第四轮：`dog->unk_24` 的字段宽度（u16 / u8 混用）

从参考汇编逐条数 `u` 的访问宽度（`u = &dog->unk_24`），得到一张表：

| 偏移 | 谁用 | 宽度 |
|---|---|---|
| +0x00 | 全部 case | **u16**（`ldrh/strh +0x24`） |
| +0x02 | case 1/3/5 | **u16**（`ldrh/strh [u+2]`）—— 计时器 |
| +0x02 | case 0/2 | **u8**（`strb [u+2]` / `ldrb [u+2]`） |
| +0x03 | case 2 | **u8**（`ldrb/strb [u+3]`） |
| +0x04 | case 1/3 | **u16**（`strh [u+4] = ex`） |
| +0x06 | case 1/3 | **u16**（`strh [u+6] = ey`） |

也就是说这个 8 字节区域在参考里是「两个 u16 + 两个 i16」，
但 case 0/2 又把它当 byte 用（bitfield 语义）。**不是一个能自洽的类型**，
是原作者的写法造成的。做法：

- `UnkBarnAnimal2C` 保持 `{ u16 unk_00; u8 unk_02; u8 unk_03; }`（case 0/2 和参数结构体用）；
- case 1/3/5 里对 +0x02/+0x04/+0x06 直接用 `*(u16 *)((char *)u + N)`；
- 计时器变量要声明成 **i32**，不能是 u16：

      i32 t2 = *(u16 *)((char *)u + 2);   // ldrh 零扩展
      if (t2) t2--;
      t2 = (i32)func_080AB788(0x1E) + 1;  // 参考只做 adds r2,r0,#1，不掩码
      *(u16 *)((char *)u + 2) = (u16)t2;  // 靠 strh 截断

  声明成 `u16` 会多出 `lsl #16 / lsr #16` 两条掩码指令（之前就是这样多的）。

case 1 还有一处之前写错的：

    // 参考：t2 = rand(0x1E)+1;  [u+4] = ex;  [u+6] = ey;
    // 旧稿：u->b.unk_00 = rand+1; u->b.unk_02 = ex; u->b.unk_03 = ey;   ← 全错位

改完：长度 3124、hunk 147 → **135**（长度比参考短 12 字节，说明还有整段没对上）。

## 12. 还差的那一件事：r8 / sb 互换

整条链现在卡在**一个寄存器对**上：

| | &b0 | e0 | 结果 |
|---|---|---|---|
| 参考 | **r8** | **sb(r9)** | case 5 里 ex 拿不到 sb → 溢出到 +0xF4 → 帧 0xFC |
| 我方 | **sb** | **r8** | ex 落进 sb → 不溢出 → 帧 0xF8 |

参考里 `&b0` 的活跃区间短（0x42→0x174）、`e0` 的长（0xC8→case 5），
按 gcc 的 `log2(refs)*refs/live_length` 应该 `&b0` 优先拿 r8 —— 参考正是如此。
我方却反了，说明我方 `e0` 的 refs/live 和参考还不一样（case 体还有 135 处差异）。

所以：**先不追这个**，把剩下的结构差异磨完，这一对自然会翻过来；
翻过来的一瞬间帧就会从 0xF8 变成 0xFC（ex 溢出）。

---

## 13. 第五轮：`wide` 要一个中间变量

参考在算 `wide` 时的指令是：

    movs r1, #0        ; wide = 0
    movs r0, #0        ; in_map = 0
    mov r8, r4         ; &b0
    ldr r4, [sp, #0xdc]
    cmp r4, #8
    bgt ...
    movs r0, #1        ; in_map = 1
    cmp r0, #0
    beq ...
    cmp r5, #1
    bne ...
    movs r1, #1        ; wide = 1
    adds r2, r1, #0    ; 拷贝给两个使用者

也就是说 `(map_id <= 8)` 被**先物质化成一个中间变量**（r0），
`&&` 才能展开成两段。写成一行 `bool wide = A && B;` 会被 GCC 折叠成一条分支链
（少了 `cmp r0,#0 / beq` 两个指令，且没有 `adds r2, r1`）。

正确写法：

    bool wide = false;
    u32 in_map = map_id <= 8;
    wide = in_map && growth == 1;

效果：一样的 3132 字节，但**前 0x3E..0x96 全部对齐**，
逐字节相同数 326 → 408，第一个结构性差异从 0x3E 推到 0x3E4。

（试过更差或无效的：`if (in_map && growth==1) wide = true;`、
`bool in_map`、`in_map != 0`。）

## 14. 剩下的 14 条指令在哪（已按 hunk 精确统计）

开关 `mov pc, r0` 在两边的位置：
我方第 **448** 条指令（0x3C6），参考第 **462** 条（0x3E2）→ 开关**之前**少 **14 条**。

按归一化 hunk 拆开（正数=参考更多）：

| 位置(ref) | delta | 归属 |
|---|---|---|
| 0x2A6 / 0x2DC / 0x316 / 0x350 | **各 +2** | 0x748 的**四个夹取块**，每块少 2 条 |
| 0x40 / 0xE4 / 0xEC / 0xF2 / 0x100 | +1,+1,+1,+3,+1 | 序言里 `&b0`/`wide` 的寄存器对不齐 |
| 0x136/0x13E/0x14A/0x16E | +1,+1,-1,+2 | 被抱起分支的 w/h 求值顺序 |
| 其余 | ±1 | 寄存器号差异 |

四个夹取块每块少的 2 条是这样的（参考）：

    ldr r1, [sp,#0x14]      ; v = area.x1
    ldr r0, [sp,#0x3c]      ; limit
    cmp r1, r0
    ble .Ldone
    add r0, sp, #0x14
    bl  func_080AB85C
    ldr r0, [sp,#0x14]      ; v = area.x1（重新读）
    b   .Ljoin
.Ldone: adds r0, r1, #0     ; v = 之前的值
.Ljoin: cmp r0, #0

我方 GCC 把它合并成「调用后重读进 r1」，省掉了 `b` 和 `adds`。
说明参考源码在这里的 `v` 是一个**真正有两次赋值**的变量，而 GCC 没能合并。
本轮试过把 `v` 挪到 if 之后（少 8 字节、hunk 变 144），**更差，已回滚**。
下一步可以试：让 `v` 的第二次赋值从不同的表达式来（例如通过指针读，
或先存到 `tmp` 再读），阻止 CSE。

---

## 15. 第六轮：四个夹取块的 if/else 形状（前 14 条差额降到 6 条）

第 14 节说四个夹取块各少 2 条。原因找到了：参考把 `v` 写成**两分支都赋值**的形状，
GCC 才会在汇合点生成一个 phi（`b` + `adds r0, r1, #0`）。

正确写法（四个块同构，只换字段/比较方向/flag/增量）：

    if (area.x1 > area.limit)
    {
        func_080AB85C(&area);
        v = area.x1;          // 调用后重读
    }
    else
    {
        v = area.x1;          // 未调用时用已读到的值
    }
    if (v == 0) { ... }

生成的汇编与参考**逐条一致**：

    ldr r1, [sp,#0x14]
    ldr r0, [sp,#0x3c]
    cmp r1, r0
    ble .Ldone
    add r0, sp, #0x14
    bl  func_080AB85C
    ldr r0, [sp,#0x14]
    b   .Ljoin
.Ldone: adds r0, r1, #0
.Ljoin: cmp r0, #0

之前写的 `i32 v = area.x1; if (v > limit) { call; v = area.x1; }` 会被 GCC 合并成
「调用后重读进 r1」，省掉 `b`/`adds` 两条 —— 也就是那 8 条差额的来源。

效果：

| 指标 | 之前 | 现在 |
|---|---|---|
| 开关 `mov pc,r0` 之前的指令差额 | **-14** | **-6** |
| 我方开关位置 | 第 448 条 (0x3C6) | 第 456 条 (0x3D6) |
| 总长 | 3132 | 3148 |
| 归一化 hunk | 136 | 136 |

（总长从"比参考少 4"变成"比参考多 12"，是因为开关**之后**还有 ~13 条多余指令，
主要在 case 1 的 0xAE0 附近有一处指令**顺序**不同、case 3 的 0xCEC 多 7 条、
case 6 的 0xF76 少 8 条。下一步按 `analysis/tmp_mig2/bighunks.py` 的列表逐个消。）

### 新的排查工具

    python analysis/tmp_mig2/switchpos.py   # 两边 switch 的指令序号 -> 前后各差多少
    python analysis/tmp_mig2/bighunks.py    # 列出 |delta|>=2 的 hunk（按 ref 地址）
    python analysis/tmp_mig2/preswitch.py   # 只看 switch 之前的 hunk

---

## 16. 第七轮：计时器变量全部用 i32（t0 也不能是 u16）

参考里 u->a.unk_00 减一的写法是：

    ldrh r4, [r7, #0x24]
    cmp r4, #0
    beq  .L
    subs r4, #1          <- 没有 lsls #16 / lsrs #16

写成 u16 t0 会得到 subs r0,r5,#1; lsls #16; lsrs #16（多 2 条）。
把 **t0 / v 也改成 i32**（和 t2 一样，靠 strh 在存储时截断）：

    i32 t0 = u->a.unk_00;
    if (t0) t0--;
    u->a.unk_00 = (u16)t0;

一共 7 处（case 0 的 v + case 1..6 的 t0），每处省 2 条 -> 总指令 1455 -> **1443**，
长度 3148 -> **3124**。开关之前的差额仍是 6 条。

### 现在整体还差 5 条（参考 1448 / 我方 1443）

bighunks.py 的净差 +5，其中最大一处：

    insert  ref@0B0A  out 0  ref 8   <- object 0xF76，case 6 的 vfunc 调用块

object 0xF76 对应参考的：

    ldr r0, [r5, #0x14]      ; found->vtable
    ldr r1, [r0, #0x44]
    adds r0, r5, #0
    bl  _call_via_r1         ; found->vfunc_44()
    lsls r0, r0, #0x18
    cmp r0, #0
    beq .L08020FA0
    ldr r0, [r5, #0x14]
    adds r0, #0x80
    ldr r1, [r0]
    adds r0, r5, #0
    bl  _call_via_r1         ; found->vfunc_80()

我方这条块在 .s 里**存在**（grep -n '_call_via_r1' 有三处，2630 行有 ldr r1,[r0,#0x44]），
所以是 diff 对齐把它算错了位置 —— 真正的缺口在别处，需要按指令流手工核一遍 case 6。

### 字段模型的最后一块拼图（还没试）

case 2 读 u->a.unk_02 时参考是：

    ldr r1, [r2, #0x24]     ; 整字
    lsls r0, r1, #9
    lsrs r5, r0, #25        ; = (word >> 16) & 0x7F

这正是**位域** u32 f : 7 /* bit 16 */ 的读法；而同一个字段的写又是 ldrb/strb
（字节视图），case 0 里 p.unk_02 = 0 的掩码又是 8 位（0xFF00FFFF）。三者互斥。
若要彻底对上，可以试把 UnkBarnAnimal2C 改成：

    u32 unk_00 : 16;   // 0..15   -> ldrh / 掩码 0xFFFF0000
    u32 unk_02 : 7;    // 16..22  -> lsls #9 / lsrs #25
    u32 unk_2f : 1;    // 23      -> lsls #8 位测试
    u32 unk_03 : 8;    // 24..31  -> ldrb [x+3]

这样 case 0 的 p.unk_02 = 0; p.unk_2f = 0; 会被 gcc 合成一次 RMW（掩码 0xFF00FFFF），
正好对上。**未验证**，是下一步最值得试的假设。

---

## 17. 第八轮：map_id 要是 i32（为了一个 bgt/bhi）

参考在算 wide 时是：

    ldr r4, [sp, #0xdc]
    cmp r4, #8
    bgt .L08020518        <- 有符号

我方一直是 bhi（无符号），因为 location_map 是 u16、gcc 知道它非负。
把 map_id 声明成 **i32** 就变成 bgt：

    i32 map_id = self->location_map;

（in_map 保持 u32 也行，关键是 map_id 的类型。）

归一化 hunk 136 -> **130**，其余指标不变（3124 字节 / 1443 条指令）。

## 18. 本轮试过但**失败**的两件事（别再试）

1. **case 4 的 p 改成整字写**：
   参考是 lsls #16 / lsrs #16 / str（整字），我方是 ldr/ands/orrs/str（字 RMW）。
   把源码改成 *(u32 *)&p = v & 0xFFFF; 之后长度 3124 -> 3116、指令 1443 -> 1439，
   离参考更远，**已回滚**。说明参考那段不是我方这段的对应物（位置对不上）。

2. **把 UnkBarnAnimal2C 改成位域**：
   case 2 的读（lsls #9 / lsrs #25）确实是位域 u32 f:7 的读法，
   但同一字段的写是 ldrb/strb（字节视图）、case 0 的掩码又是 8 位 ——
   三者互斥，说明参考里其实是**两套视图**（结构体字段 + 某处强转），
   只改结构体会把写的那一半弄坏，所以没有落地。

## 19. 现在的账

    长度     3124 / 3136   （-12 字节 = 少 6 条）
    指令     1443 / 1448   （-5 条）
    开关之前 456 / 462     （-6 条）
    归一化 hunk 130
    逐字节相同 399 字节
    帧       0xF8（参考 0xFC，差 case 5 的 ex 溢出）

开关之前那 6 条的分布（bighunks.py）：

    ref@0040 / 00E4 / 00EC / 00F2 / 0100   序言里 &b0 / wide 的寄存器对
    ref@0136 / 013E / 014A / 016E          被抱起分支 w/h 求值顺序
    ref@02A6 / 02DC / 0316 / 0350          四个夹取块（已修，可能还差寄存器号）

开关之后：

    ref@0674 / 0694   case 1 的 func_080ABC40 参数与 rand 的**指令顺序**不同
    ref@0880 / 08C0   case 3/4 边界各有 5~7 条多余
    ref@0B0A          case 6（difflib 对齐不可信，需手工核）

**下一步建议**：先手工把 case 1 的 0xAE0 段（ref@0674）逐条对齐 —— 它是唯一
一处"指令内容一样但顺序不同"的地方，修好后 difflib 的对齐会稳定下来，
后面几处才能可信。

## 20. 第九轮：确认 case 1 的 0xAE0 段其实**已经对齐**

用并排反汇编手工核了 case 1 的 func_080ABC40 调用段（ref 0x620..0x64C）：

    参考: str r2,[sp] / str r0,[sp,#4] / adds r0,r3,#0 / mov r2,r8 / mov r3,r9 / bl
    我方: 同样的 6 条，只是 r8/r9 互换

后面 adds r2,r0,#0 / adds r0,r6,#0 / movs r1,#2 / bl func_080211E4 /
movs r0,#30 / bl func_080AB788 / adds r2,r0,#1 / mov r3,r? / strh [r4,#4] /
mov r7,r? / strh [r4,#6] / strh r5,[r4] / strh r2,[r4,#2] 逐条一致。

所以 bighunks.py 报的 ref@0674 out 3 ref 13 是 **difflib 被寄存器名打乱后的错误对齐**，
不是真差异。结论：**case 1 不用再动**。

## 21. 驱动 r8/sb 互换的尝试全部失败（别再试）

目标：让 &b0 落到 r8、e0 落到 sb（和参考一致）。试过：

| 变体 | 结果 |
|---|---|
| e0/e1 声明顺序互换（先声明 e1） | 字节完全相同，无变化 |
| e0/e1 挪到 found/flag 之后 | 更差（same 399 -> 367） |
| if (in_map && growth==1) wide = true; | 序言形状对了（两个 movs），但 same 268 |
| if (in_map) wide = growth == 1; | 同上，且长度 3128 |
| if (in_map != 0) wide = growth == 1; | 同上 |

按 gcc 的优先级公式 log2(refs)*refs/live_length 算，&b0（refs 约 6, live 约 0x130）
远高于 e0（refs 约 8, live 约 0xD40），**两者谁高都不该由源码写法改变**。
所以差异更可能来自伪寄存器的**编号/冲突图**，而不是这两个变量的声明位置。
下一步若要动，应该从「参考里 e0 的 refs 到底是多少」入手（数参考汇编里 sb 的读次数）。

## 22. 当前检查点（本轮结束）

    长度 3124 / 3136      指令 1443 / 1448      开关前 456 / 462
    归一化 hunk 130       逐字节相同 399        帧 0xF8

工作区干净，门禁 clean 全量通过。本轮**没有代码变更**（三次尝试都回滚），
但把 case 1 排除掉了，并把寄存器互换的 5 种写法试完了，省下后续重复劳动。

## 23. 第十轮：case 4 两处修正（都能逐条对上）

### 23.1 found 要在 t0 之前

参考 case 4 的开头：

    .L08020D38:
        ldr r2,[sp,#0xd8] / ldr r0,[r2] / ldr r2,[r0,#0x40] / ldr r0,[sp,#0xd8]
        movs r1,#0x4b / bl _call_via_r2
        str r0,[sp,#0xe8]          <- found 先
        mov r3,sl / ldrh r1,[r3,#0x24]   <- t0 后
        cmp r1,#0 / beq / subs r1,#1

我方原来把 t0 的读取放在了调用**之前**。改成：

    i32 t0;
    found = VF40(game_object, 0x4B);
    t0 = u->a.unk_00;
    if (t0) t0--;

（case 3 / case 5 本来就是这个顺序，只有 case 4 写反了。）

### 23.2 p.a.unk_00 是**整字写**，不是 16 位写

参考：

    lsls r0,r0,#16
    add  r1,sp,#0xc0
    lsrs r0,r0,#16
    str  r0,[r1]        <- 整字！后面没有 ldr/ands/orrs

我方原来写 p.a.unk_00 = (u16)v 会生成 5 条的字 RMW。改成：

    *(u32 *)&p = (u16)v;
    dog->method_0809BB8C(&p);

现在这段**逐条对上了**（只差寄存器名和 add 的位置）：

    我方: movs r1,#0xf0 / lsls r1,#1 / adds r0,r0,r1 / lsls r0,#16 / lsrs r0,#16 / add r1,sp,#0xc0 / str r0,[r1]
    参考: movs r7,#0xf0 / lsls r7,#1 / adds r0,r0,r7 / lsls r0,#16 / add r1,sp,#0xc0 / lsrs r0,#16 / str r0,[r1]

注意：上一轮（第 18 节）试同一个改法"失败"，是因为当时 **t0 的顺序还是错的**，
两个错误互相掩盖了。教训：**改一处、看并排反汇编、再改下一处**，
不要用长度或 hunk 数当唯一判据。

### 23.3 指标变化（注意 hunk 数会骗人）

    逐字节相同   400 -> 421     （变好）
    指令数       1443 -> 1438    （离参考 1448 更远）
    归一化 hunk  130 -> 133      （变差）
    长度         3124 -> 3112    （离 3136 更远）

因为这一改**少掉 4 条本来就多余的指令**，全局偏移随之移动，
same / hunk / 长度 都会被带偏。判据应该是**并排反汇编逐条是否一致**。

## 24. 第十一轮：case 3 / case 5 的 store 块要**就地展开**

参考 case 3 的 null 分支（object 0xD08）：

    .L08020D08:
        cmp r4, #0            ; t2
        beq .L08020D12        ; t2 == 0 -> 参数分支
    .L08020D0C:
        strh r7, [r5]         ; u->a.unk_00 = t0
        strh r4, [r5, #2]     ; u->a.unk_02 = t2
        b .L080210A0
    .L08020D12:
        ... func_080200C4(self, 0xAA) ...

case 5（object 0xEE2 附近）是同一个形状。

我方原来写的是「if (t2 != 0) goto L_caseN_storeN;」——把写回放到**函数末尾的独立标签**，
gcc 就把它排到很远的地方，条件跳转变成远程跳转。改成**就地展开**：

    L_caseN_null:
        if (t2 != 0)
        {
            u->a.unk_00 = (u16)t0;
            *(u16 *)((char *)u + 2) = (u16)t2;
            goto L_080210A0;
        }
        func_080200C4(self, 0xAA);

并删掉末尾的 L_caseN_storeN 标签块。

效果（归一化 hunk）：133 -> **126**（case 5 与 case 3 各修一次）
case 4 的对应位置参考是**反方向**的（store 在参数块之后），所以 case 4 保持原样。

### 指标再次互相矛盾

    same（逐字节相同）  421 -> 506（只修 case 5）-> 439（再修 case 3）
    hunk                133 -> 126

case 3 那一改让 same 掉了 67 字节，但 hunk 降了。原因：same 是**按偏移**比对的，
块的位置一变，后面所有字节的偏移都会动。**判据以 hunk + 并排反汇编为准**，
same 只用来发现整段完全一致的区域。

## 25. 第十二轮：case 2 的位域读**不能**用整字移位代替

参考 case 2 读 t2 是位域读法：

    ldr  r1, [r2, #0x24]
    lsls r0, r1, #9
    lsrs r5, r0, #25          ; (word >> 16) & 0x7F

我方是 u8 读 + 掩码：ldrb r1,[r0,#2] / movs r7,#0x7f / ands r7,r1（同样 3 条）。

试过把源码改成等价的整字移位：

    i32 t2 = (i32)((*(u32 *)((char *)u) << 9) >> 25);

结果**全面变差**：归一化 hunk 126 -> 171，首差从 0x0A 挪到 0x14
（多出来的一次 u32 载入把 **寄存器分配整体翻掉了**，序言都变了）。
已回滚。

教训：这套代码对"多一次内存访问"极其敏感 —— 任何为了对齐某一段而增加的
load/store，都可能把全局寄存器分配推倒。**改之前先看首差有没有动**，
首差一动就说明全局分配变了，立刻回滚。

## 26. 当前检查点（本轮结束）

    归一化 hunk 126        长度 3112 / 3136
    指令 1438 / 1448       开关之前 456 / 462
    same 439               帧 0xF8

工作区干净，门禁 clean 全量通过。本轮净收益：hunk 133 -> 126（case 3/5 的就地展开）。

## 27. 第十三轮：case 4 的写回块放在参数块**之前**

参考 object 0xD38 的 case 4：

    0894 cmp r1, #0
    0896 bne.n 0x8ee        ; t0 != 0 -> 跳**前向**到写回块
    0898 ... 主路径 ...
    08EC b .L080210A0
    08EE mov r0, sl         ; <- 写回块夹在主路径和参数块之间
    08F0 strh r1, [r0, #0x24]
    08F2 b .L080210A0
    08F4 ... 参数块（func_080200C4(self, 0xAA)）...

我方原来把写回直接内联在 if 里（gcc 就生成 beq 跳过它）。改成
「if (t0 != 0) goto L_case4_store; + 把 L_case4_store 标签放在 L_case4_param 前面」：

        if (t0 != 0)
            goto L_case4_store;
        ... 主路径 ...
        goto L_080210A0;

    L_case4_store:
        u->a.unk_00 = (u16)t0;
        goto L_080210A0;

    L_case4_param:
        ...

现在这段与参考**逐条一致**（0x8EA..0x8F2）。

归一化 hunk 126 -> **123**。

注意这和 case 3/5 相反：那两处写回是**就地展开**（t2 != 0 直接落进 strh），
case 4 是 **t0 != 0 前向跳到写回块**。判断方法只能是看参考的跳转方向。

## 28. 检查点

    hunk 123      长度 3112 / 3136      指令 1438 / 1448
    开关前 456 / 462                    帧 0xF8

## 29. 第十四轮：case 3 / case 5 的计时器刷新也不要掩码

参考 case 3（object 0xC9C 附近）：

    movs r0, #0x1e
    bl   func_080AB788
    adds r4, r0, #1        <- 只有一条，没有 lsls/lsrs
    mov  r0, sb
    strh r0, [r5, #4]

我方是 t2 = (u8)(func_080AB788(0x1E) + 1); 生成 add + lsls #0x18 + lsrs #0x18（3 条）。
改成 t2 = (i32)func_080AB788(0x1E) + 1; 后只剩 add 一条。

case 3 / case 5 各一处（case 1 上一轮已经改过；case 6 的 t0 也是同样问题，但改了之后
全局指标变差，暂缓）。

### 又一次"局部对、全局漂"

| | 改前 | 改后 |
|---|---|---|
| 归一化 hunk | 123 | **122** |
| 长度 | 3112 | 3104（离 3136 更远） |
| 指令 | 1438 | 1434（离 1448 更远） |
| same | 436 | 359 |

参考那一处明明只有 1 条指令，改掉 2 条多余的反而让总数更远 —— 说明**别处还缺着**
（开关之后少约 14 条）。这种情况以 hunk 和逐条并排为准，长度只能当参考。

## 30. 第十五轮：按跳转表切分，逐 case 数指令

新增工具 analysis/tmp_mig2/casecount6.py（仓库里 analysis/casecount.py）：

1. 从 ours.bin 找到 switch 的 mov pc,r0，往前找 ldr r1,[pc,#n] 得到**字面量**地址；
2. 字面量里存的是**表基址**，不是表本身（我方 0x3DC，参考 0x3E8）；
3. 参考的表在 ROM 里是已链接的绝对地址（0x08020xxx），要减 0x08000000 和
   函数基址 0x08020260 才能换成 slice 偏移；
4. 按 7 个目标地址切段，逐段数指令。

### 结果（本轮最后一版草稿）

    case   ours   ref   delta
      0     178   176    -2     我方多 2 条
      1     110   110    +0     OK
      2     103   103    +0     OK
      3     136   136    +0     OK
      4      75    75    +0     OK
      5     138   138    +0     OK
      6     221   231   +10     我方少 10 条
    switch  456   462    -6     开关之前少 6 条

这是第一次拿到**可信的分段账**：case 1..5 的指令数**完全一致**，
问题集中在 case 0（多 2）和 case 6（少 10），加上开关前少 6。

### case 6 缺的 10 条在哪（已定位开头 2 条）

参考 case 6 开头：

    0A42 add  r5, sl
    0A44 mov  r8, r5        <- u = &dog->unk_24 落到 r8
    0A46 mov  r9, r8        <- 再拷一份到 sb（冗余，但参考就是这么生成的）
    0A48 mov  r7, sl
    0A4A ldrh r4, [r7, #0x24]

我方只有一次 mov r9, r5。这 2 条又是**同一个寄存器对**问题的表现
（u 被要求同时存在于 r8 和 sb）。剩下 8 条还没定位，下一步从 case 6 中段
（参考 object 0xF76 附近）继续核。

## 31. 第十六轮：case 6 的逐条差异（工具 case6diff.py）

按 case 边界（我方 0xA38..0xBB6，参考 0xA40..0xBC6）做归一化 diff，得到
172 vs 175 条指令，差异集中在：

1. **开头 2 条**：参考把 u = &dog->unk_24 落到 r8 后又拷一份到 sb
   （add r5,sl / mov r8,r5 / mov r9,r8），我方只有一次 mov r9,r5。
2. **close 块位置**：参考把 case 6 的 close 路径**内联**在比较处（slice 0xB06）；
   我方放在函数末尾（0xBA8）。
3. **计时器刷新**：参考是 adds r4, r0, #1（无掩码），我方是 u16 强转 -> 多 lsls/lsrs。
4. 参考有若干 mov rX, ip / mov rX, r9 的寄存器拷贝，我方直接用了原寄存器。

### 试过但都让分段账变差（已回滚）

| 改动 | case 6 ours/ref | 结论 |
|---|---|---|
| 基线 | 221 / 231（-10） | — |
| close 内联 + 计时器改 i32 | 216 / 231（-15） | 更差 |
| 只改计时器 i32（两处） | 216 / 231（-15） | 更差 |

原因：这两处改动都会重新分配寄存器，进而**把整个 case 6 的块顺序重排**，
抵消了"少两条掩码"的收益。也就是说 case 6 的 10 条缺口不是靠局部改写法能补的，
必须先让 u 的 r8/sb 双写（第 1 条）成立 —— 而那是同一个寄存器对问题的延续。

**结论**：case 6 暂时封存，等全局寄存器分配（r8/sb）先解决再说。
下一步应该回到开关之前的 6 条差额（序言里 &b0 / wide 的寄存器对），
或者 case 0 多出来的 2 条。

## 32. 第十七轮：case 0 的第三块 —— 比较顺序必须写成 x < -limit

case 0 的第三个方向块（vy < 0）参考是：

    ldr r1, [sp, #0x18]      ; y1
    ldr r0, [sp, #0x3c]      ; limit
    cmn r1, r0               ; y1 + limit
    bge .L080208FA           ; if (y1 >= -limit) 跳过

我方原来写 if (-area.limit > area.y1)，生成 negs + cmp（多 2 条）。
改成 if (area.y1 < -area.limit) 后就是 cmn，**case 0 的指令数从 178 变成 176，与参考完全相同**。

### 分段账（全部 case 对齐了，只剩 case 6 和开关前）

    case   ours   ref   delta
      0     176   176    +0   OK
      1     110   110    +0   OK
      2     103   103    +0   OK
      3     136   136    +0   OK
      4      75    75    +0   OK
      5     138   138    +0   OK
      6     221   231   +10   差 10 条
    switch  456   462    -6

### 同时试过但更差的（已回滚）

给 case 0 的第二、第四块套上 if/else 求 v 的形状（指望生成 b + adds 汇合）：
case 0 从 178 涨到 180，**更差**。说明那里参考并没有汇合块，第 31 节里
ref 0x91A 那两条 b/adds 属于别的块。判据还是分段账。

## 33. 第十八轮（重要）：被抱起分支的判断必须用**布尔变量**

参考在 0xEC 处是：

    movs r1, #0          ; t = 0
    ldrh r0, [r6, #0x24]
    cmp  r0, #0
    bne  0xf6
    movs r1, #1          ; t = 1
    0xF6: cmp r1, #0
    bne  0xfc
    b    .L080206EE

也就是 (self->unk_24 == 0) 被**物质化成一个变量**（r1），而不是直接分支。

我方原来写

    if (!*flag) goto L_080206EE;
    if (self->unk_24 != 0) goto L_080206EE;

会生成两条直接分支（少 3 条指令）。试过 if (!(self->unk_40 && self->unk_24 == 0))
也一样被折叠。**正确写法是把条件先赋给布尔变量**：

    bool carried = *flag && self->unk_24 == 0;
    if (!carried)
        goto L_080206EE;

### 效果（本轮最大的一次）

| 指标 | 之前 | 之后 |
|---|---|---|
| 逐字节相同 | 359 | **1593** |
| 开关位置 | 456 / 462 | **461 / 462** |
| 开关之前 | -6 | **-1** |
| case 0..5 | 全等 | 全等 |
| 长度 | 3100 | 3112 |

而且这一改**同时把寄存器分配带动了**：之前反复调的 r8/sb 问题基本消失，
说明它本来就是"少了一条物质化"引起的连锁反应。

### 教训

gcc 2.95 里 A && B 在 **if 条件位置**会折叠成分支链；只有把它**赋给一个变量**
才会生成逐个操作数的物质化 + cmp 序列。凡是参考里出现
movs rX,#0 / ... / movs rX,#1 / cmp rX,#0 这种形状，源码里一定有个布尔变量。

## 34. 第十九轮：case 入口地址全部对齐，只剩两处

布尔变量那一改之后，七个 case 的**入口地址和参考完全一致**：

    0x404  0x588  0x66c  0x748  0x86c  0x918  0xa40   （两边相同）

逐 case 指令数：case 0..5 全等，case 6 是 221/231（-10），开关前 461/462（-1）。

### case 5 的逐条 diff 只剩一处实质差异

    ours  097A  mov  r9, r4            ; ex 留在 sb
    ref   097A  str  r4, [sp, #0xf4]   ; ex 溢出

后面跟着 ours 的 mov r4,r9 / mov r2,r9 对应 ref 的 ldr r4,[sp,#0xf4] / ldr r2,[sp,#0xf4]。
**这就是帧 0xF8 vs 0xFC 的唯一来源**（参考多这一个槽）。

为什么参考必须溢出 ex：参考里 sb（r9）从 0xC8 起一直存着 **e0**，
case 5 里 mov r3, sb / cmp r3, #0（e0 判空）还在用它，所以 ex 拿不到。
我方 e0 在 r8 上，sb 空着，ex 就进了 sb。

仍然是"e0 与 &b0 在 r8/sb 之间互换"这一个根因，只是现在它的影响被压缩到
**1 个溢出槽 + case 5 的 3 条指令**。

### 又试了一遍、仍然更差的（已回滚）

| 改动 | case 6 | same | 结论 |
|---|---|---|---|
| 基线 | 221/231 | 1593 | — |
| case 6 close 内联 | 221/231 | 1592 | 无效 |
| case 6 计时器改 i32（2 处） | 216/231 | **562** | 大退 |
| wide 变体 B（if 里赋值） | — | 206 | 大退 |
| wide 变体 C（单表达式） | — | 200 | 大退 |

注意：case 6 的计时器**确实**该是 i32（参考是 adds r4,r0,#1），
但现在一改就把整段对齐全冲掉 —— 说明 case 6 的块顺序还是错的，
必须先把 case 6 的 10 条缺口补上，再回来改这个。

## 35. 第二十轮：又排除两件（case 6 的 u 指针类型）

试过把 case 6 的 u 从 UnkBarnAnimal2C_x2 * 收窄成 UnkBarnAnimal2C *（指向 .a）：
输出**逐字节相同**（3112 / same 1593 / case 6 还是 221），说明 gcc 对它取了
同样的地址、同样的重物化策略，改类型没用。已回滚保持与其他 case 一致。

### 现在 case 6 那 10 条已经明确是**块顺序 + 额外拷贝**，不是写法错误

参考 case 6 开头：

    0A40 movs r5, #0x24
    0A42 add  r5, sl
    0A44 mov  r8, r5          <- u 落到 r8
    0A46 mov  r9, r8          <- 再拷到 sb
    0A48 mov  r7, sl
    0A4A ldrh r4, [r7, #0x24]

我方（同样的入口地址）：

    0A40 mov  r7, sl
    0A42 adds r7, #0x24       <- 直接用 r7（caller-saved），没有 r8/sb 双写
    0A44 ...

也就是说参考把 u 固定在 r8/sb（callee-saved，跨调用保值），
我方把 u 当短命临时、每次重物化。这依然是**分配器的选择**，
和 case 5 的 ex、帧的 0xF8/0xFC 是同一个根因。

### 结论

如果把"寄存器分配"这一项扣掉，函数体在语义和结构上已经和参考等价：
case 0..5 逐段指令数相同、case 入口地址相同、只剩 case 6 的块顺序。
下一步真正要解决的是**为什么 gcc 在参考里把跨调用的指针放进 callee-saved**，
而不是继续改源码形状。

## 36. 研究：agbcc 的寄存器分配器到底按什么选寄存器

**重要发现：agbcc 的完整源码就在 ref/agbcc/gcc/ 里**（249 个文件，含 global.c /
local-alloc.c / reload.c）。下面是从 global.c 读出来的确切规则。

### 36.1 分配优先级（global.c: allocno_compare）

    pri = floor_log2(n_refs) * n_refs / live_length

**降序**处理（优先级高的先分配）；**平局按 allocno 号小的先**（return v1 - v2）。
注意 live_length 在**分母**上 —— 活得越久优先级越低，所以跑一整段的长命变量反而排在后面。

### 36.2 选哪个寄存器（global.c: find_reg）

    for (i = 0; i < FIRST_PSEUDO_REGISTER; i++)   // 从 r0 开始**递增**扫
      if (!TEST_HARD_REG_BIT (used, regno) && ...) { best_reg = regno; break; }

也就是**永远拿当前可用的编号最小的那个**。三个过滤条件：
1. reg_class_contents[reg_preferred_class(pseudo)] —— 伪寄存器的**偏好类**
   （Thumb 下低寄存器 r0-r7 和高寄存器 r8-r11 是不同类）；
2. hard_reg_conflicts[allocno] —— 冲突图；
3. 跨调用的伪寄存器只能用 **call-saved**（r4-r11）。

两遍扫描：第 0 遍避开已经被别人占用的寄存器（regs_used_so_far），
第 1 遍只避开冲突 —— 所以**多个不冲突的全局 allocno 可以共用同一个寄存器**。

### 36.3 实测数据（我方 build 的 dump）

    ;; 97 regs to allocate: 818 407 411 ... 47 79 44 45 25 273
    ;; Register dispositions: 22 in 6  24 in 10  25 in 5  47 in 9  48 in 7 ...

- 全函数约 1000 个伪寄存器里只有 **97 个是全局的**，其余由 local-alloc 按基本块分配
  （这就是为什么 r4 在最终代码里只当临时用 —— 它被 local-alloc 反复复用）。
- &b0 是伪寄存器 **96**（RTL 里 (plus:SI (reg:SI 7 r7) (const_int 124))），
  它的**长命副本是 47，最终在 r9（sb）**。
- 参考里同一个值在 **r8**。

### 36.4 结论

寄存器选择是 **RTL 的纯函数**：优先级顺序 → 依次拿编号最小的可用寄存器。
我们的 RTL 与参考只差**调度顺序**（例如 movs r1,#0 在 0x3E 还是 0x4A），
所以 r8/r9 的归属跟着变。

源码层面**没有开关**能指定寄存器；唯一的路子是把 RTL 做成完全一致，
也就是把序言里语句的顺序调到和参考的调度一致。而调度的输入又是 RTL，
这就成了"要么全对、要么差一点"的局面 —— 这也解释了为什么前面 15 种写法都无效。

### 36.5 顺手得到的新工具

    # 生成全局分配 dump（优先级表 + 冲突图 + 伪寄存器到硬寄存器的映射）
    agbcp -O2 -fhex-asm -dg dog.i -o dog.s     # -> dog.i.greg
    # 生成分配前的 RTL（可查伪寄存器编号）
    agbcp -O2 -fhex-asm -df dog.i -o dog.s     # -> dog.i.flow

伪寄存器编号的定位方法：在 .flow 里搜 (const_int <偏移>)（例如 sp+124 就是 b0）。

## 45. 第二十八轮：ROM 现在真的从 src/code_entities.cc 构建

### 45.1 两个关键修正

**修正一：冻结块必须带重定位 -> 改成汇编文本，不是 .byte。**

参考对象里有 3106 条 R_ARM 重定位。改成汇编文本后汇编器会为每条 bl 生成重定位，
链接时就能填出和参考一样的偏移。

**修正二：素材要用 recon/fomt_cn/cn_src/code_entities_cn.s，不是 asm/code_entities.s。**

两个文件大小完全一样（675979 字节），但内容有差异 -- 例如在 0x213D0 附近，
asm 那份是 0xDB 0xF9，cn_src 那份是 0x2D 0xF8。
cn_src 才是 Makefile 真正汇编进 code_entities_cn.o 的输入。
用错文件时对象会在 0x1370 处差 2 字节（一个 bl 的目标）。

### 45.2 具体做法

把每个冻结块从 asm(... .byte ...) 改成 asm(... 指令文本 ...)。要点：

- 开头 .syntax unified（.s 顶部有它，编译器输出没有），结尾 .syntax divided 还原；
- thumb_func_start X 与 non_word_aligned_thumb_func_start X 这两行是宏，跳过，
  改成 .globl X / .thumb_func / X:；
- NAME: @ 0xADDR 这种带地址注释的行同样处理；
- .LXXXX: 局部标签原样保留（每条都要，否则 ldr 字面量池引用会找不到、
  报 invalid offset, value too big）。

### 45.3 链接接入

- Makefile：EXTRA_OBJS 里 code_entities_cn.o 换成 src/code_entities.o
- fomt_cn.lds：.cn_obj_036 的输入改成 src/code_entities.o(.text)

### 45.4 结果

    make clean && make -j8 && make compare  ->  hmcn.gba: OK

**ROM 已经是纯粹从 src/code_entities.cc 构建出来的**，且逐字节一致。
对象级比对同时保持 73852 / 73852。

## 46. 第二十九轮：拆块 + 三个 NPC 触发函数转成 C++

### 46.1 先把合并的 asm 块按函数拆开（C1）

`analysis/split_asm.py` 按 `.globl NAME` 把每个 asm() 块切成一块一函数，
现在 `src/code_entities.cc` 里有 140 个 asm 块（原来是 7 个）。

- 拆的时候只有**字对齐入口**补 `.align 2, 0`；名单从
  `recon/fomt_cn/cn_src/code_entities_cn.s` 里的
  `non_word_aligned_thumb_func_start` 抓（正好 4 个：sub_08030E0A / sub_0803192E /
  sub_08031A5E / sub_08031E0A），给它们补 align 会插入填充、整体错位。
- 每块重建 `.syntax unified` ... `.syntax divided` 外壳。
- 拆完 `make clean && make -j8 && make compare` 仍然 OK，纯机械。

### 46.2 关键突破：第二个参数就是 `Location`（位域结构）

`include/actor.hh` 里已经有：

```cpp
struct PACKED ALIGN(2) Location
{
    /* +00 */ u16 map : 10;
    /* +01 */ i16 x : 16;
    /* +03 */ i16 y : 16;
};
```

所以 func_08021444 / func_0802151C 的签名是
`(Entity_080E64C8 * self, Location const * loc)`，**不要**再手搓
`struct TalkArg { u16 unk_00, unk_02, unk_04; }` 加 `& 0x3FF`：

| 写法 | 参考 | 手搓掩码 |
|---|---|---|
| map 取 10 位 | `ldrh r0,[r7]; lsls r0,#0x16; lsrs r0,#0x16` | `ldr r4,=0x3FF; ands` |
| x 取 16 位（从第 10 位起） | `ldrb r1,[r7,#1]; lsrs r1,#2` + `ldrh r2,[r7,#2]; ands r2,r4; lsls r2,#6; orrs` | 对不上 |

也就是说：**位域读法自然产生 lsls/lsrs；只有跨字节的宽位域才会出现 ands+文字池**。
换成 `Location const *` 后这两段一次就对上。

### 46.3 r8 是怎么来的：不是语义，是寄存器压力

参考把 `GetAffection()/GetAdequacy()` 的返回值放在 **r8**（高端 callee-saved），
于是多出 `mov r7,r8 / push {r7}`（序言）和 `pop {r3} / mov r8,r3`（尾声）。
我方只有 r4-r7 就够，所有寄存器编号整体差一格 —— 这正是上一轮卡住的地方。

触发条件：实体的坐标必须先各取进一个局部量，且 dx 在 sy 之前算出来。最终写法：

```cpp
    i32 sx = (i16)(self->x_q16 >> 16);
    i32 dx = loc->x - sx;
    i32 sy = (i16)(self->y_q16 >> 16);
    i32 dy = loc->y - sy;
```

注意 `sx; sy; dx; dy` 这种「先取两个再减」的排列**不行** ——
调度会把 sy 的 ldrsh 沉到后面，压力消失，r8 又不见了。
这解释了为什么之前 15 种写法都没用：要看的是 RTL 的调度/压力，不是语义。

结果：func_08021444 = 216 字节一次对上；func_0802151C = 224 字节一次对上
（结构相同，只多一个 `GetGrowthStage() != STAGE_1` 的早退）。

### 46.4 func_080212C0（228 字节）的四个细节

```cpp
EC void func_080212C0(Entity_080E64C8 * self)
{
    AActorEntity * e = (AActorEntity *)((void * (*)(GameObject *, u32))(*(void ***)self->game_object)[0x40 / 4])(self->game_object, 0x4B);
    ...
    i32 x = self->x_q16; i32 y = self->y_q16; i32 n = 8;
    u16 map = self->location_map;
    GameObject * game_object = self->game_object;      // (1)
    if (map != game_object->vfunc_14() && map != 2) n = 0;
    UnkMap m = game_object->vfunc_34(map);
    UnkMap * pm = &m;                                   // (2)
    do {
        i32 d = n << 16;                                // (3)
        u8 facing = self->facing;                       // (4)
        switch (facing) { ... }
    } while (--n >= 0 && func_080AC070(pm, e->GetBox()));
    func_080384FC(e);
}
```

1. **game_object 必须缓存成局部量**：否则 vfunc_14 调用之后会重新 `ldr r0,[r6]`，差 4 字节。
2. **&m 要先存进局部指针**：参考把地址提到循环外（`mov r7,sp`），直接用 `&m` 会被折成 `mov r0,sp`，差 2 字节且分支偏移全变。
3. **(n << 16) 必须是循环体里的局部量 d**：否则四条分支里各算一次，差 6 字节。
4. **switch 的值先复制到局部 u8 facing**：参考里那条 `adds r2,r0` 才会出现；直接 `switch (self->facing)` 会少一条，而且比较用的是脏寄存器。

四条改完，228 字节逐字节匹配。

### 46.5 新工具

| 工具 | 用途 |
|---|---|
| `analysis/split_asm.py` | 把合并的 asm() 块按 `.globl` 拆成一函数一块（自动处理对齐） |
| `analysis/fnconv.py <name> <draft.cc> [--sbs]` | 把草稿就地替换进 `analysis/tmp_mig2/ce_base.cc` 的副本、编译、按符号偏移比对，给首差和并排反汇编 |
| `analysis/agbdump.py [-dg/-df]` | 用 cpp+agbcp 直接编 `src/code_entities.cc`，产出 `build/src/code_entities.i.greg/.flow` |
| `analysis/progress.py` | 统计 code_entities 里 C++ / 冻结 asm 的字节数，并列出最小的可转函数 |
| `analysis/list_asm.py [n]` | 按大小列出所有冻结函数（找下一个目标用） |
| `analysis/mkdraft.py <sym> <body.cc> <tail-label> <out.cc>` | 生成「C++ 本体 + 原样保留块尾字节」的草稿；块尾挂无名函数时必用（会检查尾部没有重定位） |
| `analysis/fnconv_multi.py <manifest>` | 一次替换多个草稿、编译、按符号逐个报告首差 |

**坑**：harness 只替换「从 `.globl NAME` 到语句结尾」的整块，而块尾经常挂着
**无名函数的字节**（func_0802151C 后 32 字节、func_080212C0 后 160 字节）。
草稿必须把那段 asm 原样接在 C++ 后面，否则对象直接短一截，`make compare` 报
「differ: char ...」（第一差落在下一个函数开头）。

### 46.6 当前账（2026-10-24 下午）

    code_entities .text   73,852 字节
      C++                  38 个函数, 2,816 字节 (3.8%)
      冻结 asm            116 个函数, 71,036 字节 (96.2%)

    make clean && make -j8 && make compare   -> hmcn.gba: OK
    python analysis/ce_check.py              -> prefix OK (73852 bytes)

## 47. 第三十轮：剩下的大块到底是什么（结构测绘）

### 47.1 体量分布（2026-10-24 傍晚）

    code_entities 冻结 116 个符号 / 71,216 字节
      ≥2000 B     7 个 / 20,978 B (29.5%)
      1000-2000  21 个 / 26,564 B (37.3%)
       600-1000   9 个 /  6,886 B ( 9.7%)
       300-600   17 个 /  7,790 B (10.9%)
       100-300   42 个 /  7,690 B (10.8%)
         <100    20 个 /  1,308 B ( 1.8%)

也就是 **28 个函数（≥1 KB）占了剩余工作量的 67%**，30 个 <600 B 的小函数只占 14%。

### 47.2 两个最大的「函数」其实不是函数

`sub_0802FBFC`(4622) 和 `sub_08030E0A`(2852) 在 .s 里是
`thumb_func_start` / `non_word_aligned_thumb_func_start` 标出来的，但：

- **没有序言**：0xFB9C 处的第一条指令是 `str r4,[r1,#4]`，
  紧接着 0xFB9A 的 `str r3,[sp,#0x64]` —— 代码是连续流过来的，没有 `bx lr` 隔开。
- **没有尾声**：0xFB9C..0x12030 这 9,364 字节里只有 **2 条** return（`bx`/`pop pc`），
  却有 4,252 条指令、116 条 `bl`、5 张跳转表。
- 代码里直接使用 `sl`(r10) 却不保存它（`mov r5, sl` 之类），
  说明它属于**某个保存了 r8/r9/sl 的大函数**。
- 里面的 `bl .L08031C7E` / `bl .L08031F0E` 是调向同一段代码里的局部子例程。

结论：这一带是**一个（或少数几个）巨型例程**，符号只是 ROM 符号表里的入口标签，
不能逐段转成 C++；真要啃，得先找到真正的序言（0xFB9C 之前最近的一个
`push {…, lr}`）把整段圈起来，再整体重建。可以用
`analysis/find_prologue.py <lo> <hi>` 扫候选序言。

顺带排除的一个猜测：这一带**不是 ARM 模式**（按 ARM 反汇编全是 UNDEFINED），
就是 Thumb 代码 + 局部文字池。

### 47.3 值得正面硬啃的几个（都真有标准序言）

| 函数 | 大小 | 特征 | 难度 |
|---|---:|---|---|
| `func_080204CC` | 3,136 | Dog 每帧更新；**草稿已有且 3136/3136 同长**，只剩 r8/sb 分配 | ★★☆ 最有希望 |
| `func_0802F0EC` | 2,832 | `sub sp,#0x18C`，2 张跳转表，22 次调 `sub_08031E0A+0x104` | ★★★ |
| `func_0802E0FC` | 2,820 | `sub sp,#0x84`，18 次虚调用，实体更新 | ★★★ |
| `func_08027BFC` | 2,632 | 工具栈/图标（`GetTool`×14、`GetIconId`×6） | ★★★ |
| `func_0802C2E0` | 1,408 | 单跳转表 | ★★ |
| `func_080299EC` | 1,348 | 65 个调用/分支 | ★★ |

策略上和 `func_080204CC` 一样：先按跳转表切 case，逐 case 翻译 + 逐字节比对
（`analysis/fnconv.py --sbs`），最后再解决寄存器分配。

### 47.4 「区域」型的大块

0x08021634..0x08021EE0、0x08021C74..0x08023DF4、0x08023DF4..0x08025DF4
这三段里符号很稀疏，中间夹着**无名小函数**（构造函数 + 一堆辅助）。
这里的活不是「翻译」而是「找边界」：用 `analysis/find_prologue.py` 扫出序言，
先用 `.globl`/局部分段把每个小函数切出来（和 C1 拆块同一个套路），再逐个转。

## 48. 第三十一轮：无名区域函数的第一例（object 0x2104）

### 48.1 工具链

1. `analysis/map_starts.py <lo> <hi>` —— 用 objdump 反汇编整段 .text，找
   「`push {…, lr}` 且前 6 条内出现过 `bx`/`pop {…,pc}`」的位置，
   和符号表对比，就能列出**没有符号的函数边界**。
2. `analysis/byte_split.py <label> <label-off> <fn-off> <size> <cpp>` ——
   把 `.byte` 块从函数边界处切开：
   前缀（原文本 + 到函数起点为止的字节）+ C++ + 后缀字节块。
   改动写进 `src/code_entities.cc`（基线仍是 `analysis/tmp_mig2/ce_base.cc`）。
3. 判据只能用 **make compare**：见 48.3。

### 48.2 第一例

object 0x2104（CN 0x08021EF8，US 0x08022164，56 字节）——刷毛奖励：

```cpp
EC void sub_08022164(Entity_080E64C8 * self)
{
    if (!self->dog->HasBeenBrushedToday())
    {
        self->dog->AddAffection(1);
        self->dog->SetBrushed();
    }

    func_08032384(self, 1, 0);
    func_080200C4(self, 0xA7);
}
```

外部符号是从 `bl` 的 ROM 地址反查 `analysis/symbol_overrides.txt` 得到的：
0x0809AC68=`HasBeenBrushedToday`、0x0809ACE0=`AddAffection`、
0x0809ACB0=`SetBrushed`、0x08032118=`func_08032384`、0x0801FE58=`func_080200C4`。

### 48.3 重要：对象级比对从此会「假报警」

`.byte` 块里的 `bl` 是**ROM 地址算好的相对位移**（汇编时没有重定位）；
换成 C++ 后编译器会生成真正的重定位，对象里是 `f7ff fffe` 占位。
所以 `ce_check.py` 会在第一个 `bl` 处报 first diff（本例 0x210A，18 字节），
但 **`make compare` 是 OK 的**（SHA-1 与参考 ROM 相同）。

判据顺序：`make compare` > `ce_check`。以后连这种块时，ce_check 的首差
落在 `bl` 位置属正常。

### 48.4 区域里还剩下的（已测绘）

| object 偏移 | 大小 | 入口序言 | 备注 |
|---|---:|---|---|
| 0x15D4 | 136 | push {r4,r5,r6,lr} | 无名 |
| 0x16DC | 108 | push {r4,r5,r6,lr} | 无名 |
| 0x1748 | 1792 | push {r4,lr} | 无名大块 |
| 0x1E48 | 56 | push {r4,r5,lr} | 虚调用 + 早退 |
| 0x20A0 | 100 | push {r4,lr} | 无名 |
| 0x2104 | 56 | push {r4,lr} | **已转** |
| 0x213C | 84 | push {r4,r5,lr} | 位域 RMW |

## 49. 第三十二轮：区域函数连转四例（0x2104 / 0x1E48 / 0x20A0+0x20F4 / 0x213C）

### 49.1 byte_split.py 的两个坑（都踩过）

1. **换行转义**：.byte 行末尾必须是字符 \n（反斜杠 + n），第一版工具把它写成了
   真换行，源码肉眼看不出来，但 make 直接跳过不重编（.o 比 .cc 新），于是
   make compare 用旧 ROM「假绿」。
   **教训：每次转完必须看到 CP 和 LD 两行，只看到 compare OK 不算数。**
2. **nm 的符号跨度会把多个函数算成一个**：object 0x20A0 的符号跨度是 100 字节，
   但里面其实是 84 字节函数 + 16 字节函数（0x20F4）。转换前一定先跑
   analysis/map_starts.py 看真实边界。这次是先按 100 字节转，链接时
   .cn_obj_036 和 .cn_obj_037 重叠才发现的。

### 49.2 本轮的五个函数

| object | US | 大小 | 内容 |
|---|---:|---:|---|
| 0x2104 | 0x08022164 | 56 | 刷毛奖励：HasBeenBrushedToday / AddAffection(1) / SetBrushed + func_08032384/func_080200C4 |
| 0x1E48 | 0x08021F08 | 56 | if (self->[0x3E]) { e = vfunc_40(0); if (e->vfunc(0xA0)) return; } func_0803242C |
| 0x20A0 | 0x08022100 | 84 | 马：unk_20 == 2 时把 {a=0xB4,b=0} 交给 Horse::method_0809BC24，再刷动画 |
| 0x20F4 | 0x08022154 | 16 | return !dog->HasBeenBrushedToday(); —— **返回类型是 bool** |
| 0x213C | 0x0802219C | 84 | limit > 59 时改朝向 + {a=0x3C} → Horse::method_0809BC40 |

### 49.3 三个新经验

1. **返回类型决定 bool 归一化**：EC u32 f() { return !x; } 会多出
   lsls r0,#24 / lsrs r0,#24 两条；参考里没有，说明原函数是 EC bool。
2. **被调用方忽略参数，签名照样要有**：Horse::method_0809BC40 的反汇编只用 r0
   （movs r1,#2; str r1,[r0,#0x20]），但调用点仍然 mov r1, sp 传了一个
   UnkBarnAnimal2C*。所以声明必须是 (UnkBarnAnimal2C const *) —— 已改
   include/horse.hh 与 src/horse.cc（函数体不变，字节能对上）。
3. **位域结构**：这类 .byte 区里「掩码 + orr + 掩码」的写法是 16/8 位位域写入。
   写成 struct { u32 a:16; u32 b:8; u32 c:8; } 的局部量能一次对上
   （0x20A0 的 a=0xB4; b=0; 与 0x213C 的 a=0x3C;）。
   注意同一个结构体只定义一次（重复定义会报 no default constructor）。

## 50. 第三十三轮：又三个区域函数（0x245C / 0x2294 / 0x23E4）

| object | US | 大小 | 内容 |
|---|---:|---:|---|
| 0x245C | 0x080224BC | 40 | if (func_08032370(self)) func_080224E4(self, arg); func_0803242C(self, arg) |
| 0x2294 | 0x080222F4 | 44 | func_08032900(game_object->map/x/y) 的结果写 self->[0x8B]，再调 func_08032690 |
| 0x23E4 | 0x08022454 | 68 | 位域 {a=(u16)arg, b=0} 交给 Chicken::method_0809BD20，再 func_080228B4(self, func_08022950(self), facing) |

### 50.1 新坑：字面量池会让「函数边界」判断出错

map_starts.py 靠「序言前面 6 条内出现 bx / pop pc」来判定函数起点。
如果两个函数之间夹着 4 字节字面量池（例如 00 00 ff ff ff ff 00 ff），
反汇编会把它当指令，窗口就被挤掉，结果把两个函数算成一个：

    0x23E4 的真实长度是 68（0x23E4..0x2428），但 map_starts 报成 120
    （一路算到 0x245C），因为 0x2428 的 push {r4,lr} 前面隔着字面量池。

后果：按 120 字节转换 → 后面的函数被吞掉 → 整段后移、make compare 全红。

**修正做法**：转换前用反汇编确认函数真正的结尾 ——
最后一个 bx rX / pop {…,pc} 之后、再下一个 push {…, lr} 之前，
中间的 .align 2, 0 加 .4byte 字面量都属于上一个函数。

### 50.2 小抄

- func_08032370（entity_actor.o，CN 0x08032104）：返回 bool，用于条件调用。
- func_080228B4（object 0x2854）、func_08032690、func_08032900 都还是 asm，
  在草稿里直接声明即可（签名按反汇编的寄存器用法写）。
- Chicken 的 method_0809BD20 头文件里已经有，无需改。

## 51. 第三十四轮：又两个区域函数（0x2A28 / 0x2968）

| object | US | 大小 | 内容 |
|---|---:|---:|---|
| 0x2A28 | 0x08022A88 | 36 | 对 self->dog 连续三次调用：ResetSick()；if (IsUnhappy()) ResetUnhappy() |
| 0x2968 | 0x080229C8 | 48 | u32 ok = 0; if (location_map == 2 && !IsSick() && !IsUnhappy()) ok = 1; return ok; |

### 51.1 0x2968 的写法要点

参考用 r5 存结果、单一出口（r5 = 0 开头，三条条件都是「不满足就跳结尾」，
最后 r5 = 1）。写成三个独立 if + return 会变成两条 movs r0 分支、且不保存 r5。

正确形状：**把条件合成一个 && 链，结果放进局部变量**：

    u32 ok = 0;
    if (self->location_map == 2 && !IsSick() && !IsUnhappy())
        ok = 1;
    return ok;

### 51.2 0x2AD8（32 字节）暂时放弃

    Box 四字段写入：x1 = x-7, y1 = y-4, x2 = x+7, y2 = y+5（x/y 来自 [self+0xA]/[self+0xE]）

正文能逐条对上，但**尾声寄存器**差一个：

    ours  pop {r1} / bx r1
    ref   pop {r2} / bx r2

试过 Box * 返回（pop r1）、void 返回（pop r0）、Box 按值返回（多 28 字节），
都不出 r2。判断是 agbcc 在 thumb-interwork 返回序列里挑「当前最空的低寄存器」，
需要让 r0/r1 在结尾都活着才可能选 r2 —— 暂不值得为 2 字节继续试，保持冻结。

### 51.3 锚点小技巧

成片的 .byte 块里要转中间某个函数时，先在块里插一行
. L<US地址>: 形式的标签（标签不产生字节），再用 byte_split.py 以它为锚点即可；
如果函数起点落在某条 .byte 行中间，先把那行拆成两行再插标签。

## 52. 第三十五轮：0x2A4C / 0x2B10 / 0x15D4 这一族暂缓

这一轮把 0x2A4C(140)、0x2B10(168) 和之前挂起的 0x15D4(136) 都过了一遍，
结论一致：**它们是「new 工厂 + 多位域结构体」族，需要建模别的对象里的类**，暂缓。

### 52.1 工厂函数的三段式

    r5 = self->dog->method(...)          ; 取一个成长/等级值
    r6 = __builtin_new(0x8C)             ; 分配 0x8C 字节
    ... 用 func_0802161C/func_08021620 组一个 16 字节的出参结构体 ...
    obj = func_080324BC(r6, self, 2, N, struct)
    if (self->[0x41] == 8) { 初始化 obj 的若干字段 }
    return obj

func_080324BC 在 code_entities_080320DC.o（CN 0x08032250），不是本对象的函数；
__builtin_new 是 C++ operator new。要写成 C++ 得先给这个 0x8C 字节的类一个定义
（当前头文件里没有），代价远大于收益。

### 52.2 0x2A4C / 0x2998 的多位域结构体

    v = Rand(120) + 0xF0                  ; 16 位
    [sp] &= 0xFFFF0000; [sp] |= v
    [sp] &= 0xFFFF80FF; [sp] |= 0xF0 << 14
    [sp] |= 0x80 << 16;  [sp] &= <mask>

即一个 4 字节结构体里挤了 16 位 + 7 位 + 1 位 + … 的位域。要逐字节对上，
得把位域宽度和顺序猜对（0x2998 还少一个字段），比 0x20A0 那个 3 字段版麻烦得多。

### 52.3 目前的取舍

- 已经完成的 13 个无名函数 + 39 个具名函数就是「形状清楚、能逐字节对上」的部分。
- 剩下的候选按性价比排序：
  1. 先啃析构函数族（0x2390 / 0x2C00 / 0x16DC）——需要给对应类补 vtable 常量与
     基类析构调用，模型建好后可以一次转 3 个。
  2. func_080204CC 的寄存器分配（3,136 字节，草稿 3136/3136 已同长）。
  3. 工厂/位域族（本节）留到最后。

## 53. 第三十六轮：析构族五个一次拿下（0x344 / 0x16DC / 0x2390 / 0x2C00 / 0x3894）

之前判断「析构族要建模类」，实际**不需要建类**——用「自由函数 + 显式 vtable 字面量」
就能逐字节对上。识别特征：块以 70 B5 82 B0 05 1C 0E 1C 开头
（push {r4,r5,r6,lr}; sub sp,#8; adds r5,r0; adds r6,r1）。

### 53.1 通用配方

    EC void sub_XXXX(void * self, u32 arg)
    {
        *(void **)((char *)self + 0x14) = (void *)0x080Exxxx;   // 本类 vtable（字面量地址）

        AActorEntity * e = (AActorEntity *)self;
        ((Actor *)*(void **)((char *)self + 0x34))->SetLocation(e->GetLocation());

        *(void **)((char *)self + 0x14) = (void *)0x080E5690;   // 基类 vtable

        UnknownEntityThing * thing = *(UnknownEntityThing **)((char *)self + 0x10);
        if (thing != nullptr)
            delete thing;

        if (arg & 1)
            operator delete(self);
    }

要点：
- vtable 数据在别的对象里、且没有符号，所以只能写字面量地址；str 到 +0x14 就是普通存储。
- delete thing（UnknownEntityThing 有虚析构）会编成 ldr r0,[r1+4]; ldr r2,[r0+8];
  r1=3; bl _call_via_r2，正好是参考的样子。
- operator delete(self) 在 agbcc 里可直接调用（对应 __builtin_delete）。

### 53.2 五个实例的差异

| object | 大小 | 本类 vtable | 坐标回写 |
|---|---:|---|---|
| 0x344 | 96 | 0x080E5908 | if ([0x40]) x=[0x3C], y=[0x3E] |
| 0x16DC | 108 | 0x080E5868 | if ([0x3D]) x=[0x38], y=[0x3A] |
| 0x2390 | 84 | 0x080E57DC | 无 |
| 0x2C00 | 84 | 0x080E5750 | 无 |
| 0x3894 | 84 | 0x080E56C4 | 无 |

坐标回写部分是：

    if (*(u8 *)((char *)self + 0x3D) != 0)
    {
        *(u32 *)((char *)self + 8) = (i32)(*(i16 *)((char *)self + 0x38)) << 16;
        *(u32 *)((char *)self + 0xC) = (i32)(*(i16 *)((char *)self + 0x3A)) << 16;
    }

### 53.3 边界教训（又一条）

0x344 的「108 字节」是 map_starts 的误判；该块实证只有 96 字节
（含函数末尾 8 字节字面量池）。凡是块以 .byte 结尾且最后几字节是
08 59 0E 08 这类形如地址的数据，那 8 字节就是本函数的字面量池，
算进函数长度里。

## 54. 第三十六轮：func_080204CC 重新定位卡点

重跑基线（dogexp.py base）：**3112 / 3136 字节，逐字节相同 1593，首差 +0x00A**。

这次把「首差」看清楚了：+0x00A 是 **栈帧大小**

    ref:  sub sp, #252 (0xFC)
    ours: sub sp, #248 (0xF8)

前面 5 条指令（push / mov sl / mov r9 / mov r8 / push r5r6r7）完全一致，
所以并不是之前记的「r8/sb 分配错了导致开头就分叉」，而是：

1. 帧大小差 4 字节；
2. 局部变量落点不同：参考把那个指针局部放在 sp+0xF8(248)，
   我们把同类局部放在 sp+0xF4(244)；另一处参考用 add r1, sp, #232、
   我们用 add r1, sp, #240 —— 落点差了 8 字节，方向还不一致。

结论：**局部变量的类型/大小和参考不一致**，导致分配器给出的槽位整体错位。
接下来该做的是把每个局部量逐一和反汇编里的 [sp, #N] 对表，
而不是继续试寄存器（r8/r9 那条旧结论是误判）。

### 54.1 对表方法

用 objdump 反汇编 0x46C..0x10AC，grep 各槽位的读写点，
把每个槽位的读写点列出来，再回到草稿里找对应的变量；一旦某个槽位对不上，
说明前面某个局部量的类型（Box / i32 / 指针）写错了。

### 54.2 sp 槽位对表（本轮实测）

把 0x46C..0x10AC 的 [sp, #N] 全部统计出来（load/store 次数）：

| 偏移 | ref | ours | 含义 |
|---:|---|---|---|
| 0..228 | 完全一致 | 完全一致 | 前半段所有局部量 |
| 232 | 12/6 | 1/1 | ref: found |
| 236 | 1/1 | 2/1 | ref: prev_x |
| 240 | 1/1 | 16/7 | ref: prev_y |
| 244 | 2/1 | 10/1 | ref: 候选实体的 x（0xDE6 处 spill）；ours: found |
| 248 | 10/1 | — | ref: flag 指针；ours 在 244 |

结论：**帧顶 5 个槽 vs 我们 4 个**，found 在 ref 里落在最低的 232，
我们却落在 240；prev_x/prev_y 在 ref 是 236/240，我们是 232/236。
也就是说 ref 多了一个「候选实体 x 的 spill 槽」(244)，并且**声明顺序不同**，
导致整体错位 4~8 字节。

已试过把 ex/ey 提升到函数作用域（加 ex_spill/ey_spill），
被优化掉了，same 仍是 1593 —— 说明 spill 不是靠加局部量能逼出来的。

下一步建议（留给下一轮）：
1. 调整草稿里 found / prev_x / prev_y / flag 的**声明顺序**，让 found 拿到最低槽；
2. 在 0xDE6 对应位置（draft 第 546 行那个 case 块）让编译器确实需要溢出候选 x
   （例如把它的使用拉远到函数末尾的参数构造处）。

### 54.3 重要：dogexp.py 的模板是 dog_base.cc，不是 dog_update.cc！

dogexp.py 第 96 行会把 dog_base.cc（+变体）**重新写回** dog_update.cc，
所以直接改 dog_update.cc 完全不生效（本轮前半段的两次「无变化」就是这么来的）。
以后改草稿一律改 **dog_base.cc**。

### 54.4 声明顺序扫描（dog_base.cc）

把 found / flag / e0 / e1 四个声明做排列，其余不变：

| 变体 | same |
|---|---:|
| 原始（e0,e1,found,flag） | 1593 |
| found 提前 | 1563 |
| flag 提前 | 1630 |
| **found 放到 e1 之前** | **1642** |
| found 挪到最后 | 1519 |

采用 1642 那个顺序（e0, found, flag, e1）作为新基线，已同步到 dog_base.cc / dog_update.cc。

帧大小仍是 248 vs 参考 252，说明还缺一个真实的 4 字节溢出槽；
下一步应在 0xDE6 对应处（case 块里候选实体的 x）制造「跨调用存活」的情形。

## 55. 第三十八轮：区域函数小批量（67 → 70）

本轮新转：
| object | US | 大小 | 内容 |
|---|---:|---:|---|
| 0x41C4 | 0x08024224 | 16 | return !((Animal*)dog)->HasBeenBrushedToday(); |
| 0x41D4 | 0x08024234 | 12 | return ((Sheep*)dog)->CanBeSheared(); |
| 0x41E0 | 0x08024240 | 12 | return ((Livestock*)dog)->IsSick(); |
| 0x42AC | 0x0802430C | 12 | ((BarnAnimal*)dog)->StartPregnancy(); |
| 0x42B8 | 0x08024318 | 94 | 羊：刷毛奖励 + 30% ResetUnhappy + 未生病播动画（0xA3） |
| 0x4318 | 0x08024378 | 62 | ConsumeProduct() 返回值 + func_0802405C 算动画 + SetAnim |
| 0x4358 | 0x080243B8 | 34 | ResetSick()；if (IsUnhappy()) ResetUnhappy() |

### 55.1 新坑：转换区间必须落在 4 字节边界

byte_split.py 生成的「后缀块」以 .align 2, 0 开头（4 字节对齐）。
如果区间终点不是 4 的倍数，.align 会多补 2 字节，整个对象就 +2 / +4，
链接时报 .cn_obj_036 与 .cn_obj_037 重叠。

对策：fn_off + size 一定要 4 字节对齐（把函数尾部的 00 00 填充一起算进区间）。
本轮 0x42B8 那次就是终点 0x437A（非对齐）导致 +2。

### 55.2 失败的 0x419C（已存档）

    ok = 0;
    if (!IsPregnant()) ok = !CanBeMadePregnant();

参考用的否定惯用式是 lsls / lsrs / negs / lsrs（等价于与 0 比较），
而 agbcc 对 !x 和 (x == 0) 都生成 movs / eors。
草稿存于 archive/analysis/drafts/b419C.cc，待换 ok 的类型（u8）再试。

## 56. 第三十九轮：0x419C 的否定惯用式（两次尝试都失败）

目标：object 0x419C（40 字节）

    ok = 0;
    if (!IsPregnant()) ok = !CanBeMadePregnant();
    return ok;

参考代码在第二次调用之后是：

    0600  lsls r0, r0, #24
    0e00  lsrs r0, r0, #24      ; 截断成 u8
    4240  negs r0, r0
    0fc5  lsrs r5, r0, #31      ; r5 = (v == 0)

已试：
1. ok 为 u32，ok = !CanBeMadePregnant()          -> movs r1,#1 / eors
2. ok 为 u8  + (u8)!...                          -> movs r1,#1 / eors
3. 先取 u8 v = (u8)CanBeMadePregnant()，ok = (v == 0)  -> 代码变长（链接报重叠）

结论：agbcc 只要知道被调函数返回 bool，就一定用 eors 取反；
参考里用 negs/lsrs，说明**原函数声明不是 bool**（可能是 u8/int）。
下次可以试着在 sheep.hh 里把 CanBeMadePregnant 的返回类型改成 u8 再试
（改头文件要小心别的调用点）。

### 56.1 顺带确认：text 块的转换路径

- 带 .globl 的 text 块（如 0x4478 = func_080244D8）用
  mkdraft.py + fnconv_multi.py 直接转，已成功。
- 夹在别的函数体中间、没有任何标签的 text 片段（0x4BF4/0x4B88 之类）暂时没有办法，
  除非先给它插一个标签——但 text 块里插标签要改 .s 行，风险较高，暂缓。

### 56.2 0x419C 追加三次尝试（仍失败）

| 写法 | 产物 |
|---|---|
| i32 v = ...; ok = !v; | cmp r0,#0 / bne / movs r5,#1（分支式） |
| u32 v = ...; ok = !v; | 同上（分支式） |
| u8 ok + (u8)!... | movs r1,#1 / eors |
| u8 v; ok = (v == 0) | 代码变长，链接重叠 |

参考要的是无分支的 negs/lsrs 形式（= (v == 0) 当值算）。
GCC 2.95 只在「值上下文」才这么编，而 if 体里的赋值被编成了分支。
下一步可以试三目表达式：

    ok = !A ? !B : 0;

以及把 CanBeMadePregnant 的返回类型临时改成 u8（要同时改 sheep.hh/sheep.cc，
并确认 sheep.o 字节不变）。这 40 字节先放着。

## 57. 第四十轮：多位域族三连（0x3568 / 0x437C / 0x36A8，共 424 字节）

之前一直回避的「多位域结构体」族，这次一次摸清，三个函数全部对上。

### 57.1 结构体定义

    struct UnkP
    {
        u32 a : 16;
        u32 b : 7;
        u32 c : 1;
        u32 d : 8;
    };

对应反汇编里那串 RMW：

    p &= 0xFFFF0000; p |= v;        // a = v（16 位）
    p &= 0xFF80FFFF; p |= 0x3C<<16; // b = 0x3C（7 位，bits 16-22）
    p |= 0x80 << 16;                // c = 1（1 位，bit 23）
    p &= 0x00FFFFFF;                // d = 0（8 位，bits 24-31）

（0x3568 是 c = 0，所以少一条 orr，这也是它比另外两个少 4 字节的原因之一。）

### 57.2 三个函数

| object | US | 大小 | 内容 |
|---|---:|---:|---|
| 0x3568 | 0x080235C8 | 144 | 未怀孕：rand 参数 + method_0809B94C；收尾 SubtractAffection(10)/SetUnhappy/func_08032384(0,0)/func_080200C4(0xA2) |
| 0x36A8 | 0x08023708 | 140 | 同上，但 c = 1、动画值 0xA2 |
| 0x437C | 0x080243DC | 140 | 同上，c = 1、动画值 0xA4、中间调 func_08023FB0 |

### 57.3 经验

- 位域结构体在同一 TU 里只能定义一次（第二次定义会报 no matching constructor）。
- 掩码序列就是位域宽度的直接证据：0xFF80FFFF => 7 位字段，0xFF7FFFFF => 1 位，
  0x00FFFFFF => 8 位。按掩码反推宽度即可。

## 58. 第四十一轮：从 ROM 反推 item .def（analysis/extract_item_defs.py）

### 58.1 脚本

    python analysis/extract_item_defs.py           # 生成 analysis/out/item_defs/
    python analysis/extract_item_defs.py --check   # 再和 data/item/*.def 对比

读串逻辑复刻引擎循环 0x0804E718：

| 字节 | 处理 |
|---|---|
| 0x00 | 字符串结束 |
| 0x05 0x00 | 字符串结束（控制码终止） |
| 0x05 xx | 2 字节控制码，跳过 |
| 0x81-0x9F / 0xE0-0xEA | 2 字节字符 |
| 0x0D / 0x0A | 换行，1 字节 |
| 其他 | 1 字节字符 |

### 58.2 表地址

| kind | 表地址 | 结构 | 条数 |
|---|---|---|---|
| tool | 0x080E9EEC | 12 字节 {name, u16 icon, desc} | 81 |
| food | 0x080ED3D8 | 16 字节 {name, flags, i8 stamina, i8 fatigue, u16 icon, desc} | 171 |
| article | 0x080EF738 | 12 字节 {name, u16 icon, desc} | 95 |
| product | 0x080EFBAC | 4 字节 {price:15, kind:1, item:8} | 103 |

### 58.3 输出

    analysis/out/item_defs/tool.def       // o( IRON_SICKLE, 403, sToolName00, sToolDesc00 )  + 地址/长度注释
    analysis/out/item_defs/food.def
    analysis/out/item_defs/article.def
    analysis/out/item_defs/product.def
    analysis/out/item_defs/symbols.txt    // 符号 -> 地址 -> 中文件名
    analysis/out/item_defs/item_defs.json // 全量：地址、长度、结束符类型、原始字节、解码文本

### 58.4 验证

和现有 data/item/*.def 的 o(...) 载荷逐条对比：tool 81/81、food 171/171、
article 95/95、product 103/103 全部一致。

### 58.5 注意：不能用 font_final.csv 解码

font_final.csv 的索引空间和这块字库不一致（它的 3244 号是「镰」，而字库里
3244 号渲染出来是「铁」）。正确解码方式是用 render_text.py 渲染字模；
本脚本用 analysis/out/rodata_by_addr.txt 的「地址 -> 文本」表做注释，
表里没有的地址就只记录原始字节（name_hex / desc_hex）。

## 59. 第四十二轮：hex 反写（strings.hex / IPS / patched ROM）

字符映射先跳过，先做「地址 + 原始字节」的回写通路。

### 59.1 工具

    python analysis/make_hex_patch.py           # 生成 strings.hex + items.ips
    python analysis/make_hex_patch.py --check   # 校验 ROM 与 strings.hex 是否一致
    python analysis/make_hex_patch.py --write   # 把 strings.hex 写进 items_patched.gba

产物（都在 analysis/out/item_defs/）：

    strings.hex        694 条：地址、槽位长度、十六进制字节、归属（tag + name/desc）
    items.ips          IPS 补丁（offset = addr - 0x08000000）
    items_patched.gba  打完补丁的 ROM 副本（--write 时生成）

### 59.2 strings.hex 格式

    0x080E8B08    7  96 CB 96 E3 89 F0 00   # IRON_SICKLE tool.name

- 第 1 列 地址，第 2 列 **槽位长度（含 0x00 结束符）**，第 3 列起是字节。
- 只改第 3 列；长度必须和槽位一致（要缩短就补 0x00，读取方遇到第一个 0x00 就停）。

### 59.3 实测回写

把 0x080E8B08 的第 2 个字节 0xCB 改成 0xCE（铁 → 铜），执行 --write：

    changed bytes: 1 ['0xe8b09']
    new value at 0xE8B08: 0x96

只有目标字节变化，其余 694 条不变（--check 694/694）。

### 59.4 约束

- 槽位长度是硬约束：原地覆写不能超过日文原串占的字节数，否则踩掉下一条。
- 本项目的构建会从 HMCN.gba 用 fill 段取数据，所以真正落地要改的是**参考 ROM**
  （或 fill 源），再重跑 gen_assets；make compare 之后是拿改过的 ROM 自己比自己，
  需要人为更新参考。
