# 事件脚本条件渲染规范（给编辑器）

## 目标

把出口/事件脚本里的字节码还原成类似 C 的可读结构：

```c
if (facing == 1) {
    setActorFacing(0, 0);
    setActorFacing(44, 0);
    setActorAnim(0, 238);
    ...
    return;                       // end
}

if (cond063() != 1) {
    talkBegin();
    talkDisplay(0);               // "不能骑着马外出、"
    ...
    return;
}

...

fadeOut(2, 1);
SET_MAP(7, 104, 496);
setActorPosition(0, 104, 496, 1);

if (var(301) == 0
    && mem[3] == 1
    && mem[0] == 0
    && mem[1] == 30
    && mem[2] >= 9 && mem[2] < 19
    && getActorLocation(1) != 7
    && getActorLocation(2) != 7
    ...) {
    var_write(301, 1);
    PLAY_SCRIPT(796);             // 凯伊登场
}

fadeIn(2, 1);
```

## 一、前置：正确的反汇编器

### 操作数长度

```c
int opSize(int op) {
    switch (op) {
    case 0x13: case 0x14: return 5;   // pushm / popm   操作数 4 字节
    case 0x13: case 0x14: case 0x17: return 5;   // pushm/popm/push 立即数 4 字节
    case 0x18: case 0x19: case 0x1A: case 0x1B:
    case 0x1C: case 0x1D: case 0x1E: return 5;   // 跳转，目标 4 字节
    case 0x21: return 5;              // call，函数 id 4 字节
    case 0x22: return 3;              // push16
    case 0x23: return 2;              // push8
    case 0x24: return 5;              // select
    default: return 1;
    }
}
```

### 语义（栈机）

```
push8/push16/push/pushm   压栈
pop / popm                出栈
dup                       复制栈顶
equ                       栈顶两个：mem[次顶] = 栈顶，并回写次顶
cmp                       弹出两个，压入 (a <=> b)  结果 -1 / 0 / 1
and / or                  弹出两个，压入逻辑与/或
add/sub/mul/div/mod       算术
inc/dec/neg/not           单目
b   T                     无条件跳到 T
blt/ble/beq/bne/bge/bgt T 弹出比较结果，按条件跳转（与 cmp 配合）
call F                    调用脚本函数 F
end                       结束
```

**关键：`cmp` + `beq T` = `if (a == b) goto T`**

`cmp` 产生 (a <=> b)，`beq` 在结果 == 0 时跳转，即 a == b。

## 二、条件识别模式

### 模式 1：`if (expr == N)`

```asm
  <压栈 expr>
  push8  N
  cmp
  beq    TARGET        ; expr == N → 跳转
```

### 模式 2：布尔物化（编译器生成的）

```asm
  <压栈 expr>
  push8  0
  cmp
  beq    L1
  push8  0
  b      L2
L1:
  push8  1
L2:
  ...                  ; 栈顶 = (expr != 0) ? 1 : 0
```

这就是 `(expr != 0)` 的布尔值。**渲染时直接折叠成 `(expr)`。**

### 模式 3：`&&` 链

```asm
  <布尔1>
  <布尔2>
  and
  <布尔3>
  and
  ...
  beq    FAIL          ; 全部为真才继续
```

渲染为 `if (b1 && b2 && b3 && ...) { ... }`

### 模式 4：`if (a >= b)` / `if (a < b)`

```asm
  pushm mem[2]
  push8  9
  bge    L1            ; mem[2] >= 9 → 真
  push8  0
  b      L2
L1:
  push8  1
L2:
```

渲染为 `mem[2] >= 9`。

### 模式 5：`!=`

```asm
  push8  1
  call   0x014        ; getActorLocation(1)
  push8  7
  cmp
  bne    L1           ; != 7 → 真
  push8  0
  b      L2
L1:
  push8  1
L2:
```

渲染为 `getActorLocation(1) != 7`。

## 三、函数名和参数名

### 已确认的脚本函数

```
0x002  setActorPosition(actor, x, y, facing)    ← 4 参数
0x003  getActorX(actor)
0x004  getActorY(actor)
0x005  setActorFacing(actor, facing)
0x006  getActorFacing(actor)
0x00A  actor_00A(actor, arg, speed)            ← 设置移动
0x00B  actor_00B(actor, arg, speed)
0x00C  actor_00C(actor)
0x00D  setActorAnim(actor, anim)
0x00F  disableActor(actor)
0x013  opposite(facing)
0x014  getActorLocation(actor)
0x016  SET_MAP(loc, x, y)                      ← 3 参数
0x019  playBgm(start, song)
0x01B  playSong(start, song)
0x01E  talkEnd()
0x01F  talkBegin()
0x020  talkBegin2()
0x021  talkClose(stringIndex)                  ← 参数是 STR 块索引
0x022  talkDisplay(stringIndex)
0x023  talkDisplay(stringIndex)
0x02C  setSpeaker(actor)                       ← 立绘/说话者
0x02F  setPortrait(portraitId)
0x033  fadeOut(speed, type)
0x034  fadeIn(speed, type)
0x036  wait(frames)
0x037  PLAY_SCRIPT(scriptIndex)                ← 播放另一段脚本
0x03D  var_read(varIndex) / var_read(slot, varIndex)
0x03E  var_write(varIndex, value)
0x03F  cond03F()                               ← 未知
0x040  cond040()                               ← 未知，返回 0-3
0x063  cond063()                               ← 未知
0x080  x080(actor)
0x134  mineInit(mineType, arg)
```

### 全局变量名（已确认）

```
var(0)    季节    1=春 2=夏 3=秋 4=冬
var(1)    年      0=第一年
var(2)    日      1-30
var(3)    小时    0-23
var(301)  事件 796（凯伊登场）完成标志  1=触发过 2=已完成
```

### 字符串

`talkDisplay(n)` / `talkClose(n)` 的参数 n 是脚本 `STR` 块的字符串索引。

解码方法见 `analysis/map/map_format.txt` 与 `map_editor/README.md`。

## 四、UI 设计建议

### 事件面板分三块

```
┌─ 概要 ─────────────────────────────────┐
│ 出口 0x02B0  (37,4)-(47,5)  22 格       │
│ 脚本 #172  0x08502EC8  684 字节         │
│ 切图 → 南矿石镇 (loc 7) 落点 (104,496)  │
│ 剧本 → #796「凯伊哥哥！！」(3 个)       │
└──────────────────────────────────────┘
┌─ 条件 ─────────────────────────────────┐
│ if (facing == 1) { ... return; }        │
│ if (cond063() != 1) { 提示"不能骑着马外出" ; return; } │
│ if (func03F()==0 && func040()==3) { 提示"不能抱着鸡外出"; return; } │
│ SET_MAP(7, 104, 496)                    │
│ if (var(301)==0 && mem[3]==1 && ...) {  │
│     PLAY_SCRIPT(796)                    │
│ }                                       │
└──────────────────────────────────────┘
┌─ 反汇编 ───────────────────────────────┐
│ （现有视图，默认折叠）                  │
└──────────────────────────────────────┘
```

### 条件行可点击

点击 `facing == 1` → 高亮反汇编里对应的 `cmp` + `beq`。

点击 `PLAY_SCRIPT(796)` → 跳到脚本 #796 的事件视图。

### 文本直接内联

`talkDisplay(0)` 后面直接显示解码后的文本：

```
21  push8 0
23  call  0x023 talkDisplay(0)    ; "不能骑着马外出、"
```

## 五、实现步骤

1. **符号化反汇编**（函数名 + 参数 + 字符串内联）—— 先把现有视图改好读
2. **条件折叠**：识别第二节的 5 种模式，把 `cmp/beq/push8 0/b/push8 1` 折叠成表达式
3. **结构还原**：把 `beq TARGET` 变成 `if (...) { ... }` 嵌套
4. **函数语义补全**：`0x02C` / `0x02F` / `0x036` / `0x03F` / `0x040` / `0x063` 待命名

第 2 步是关键，建议先做一个「表达式栈」：

```c
struct Expr { string text; int kind; };   // kind: CONST / MEM / CALL / OP
stack<Expr> st;

遇到 push8/push16/pushm  → st.push(CONST/MEM)
遇到 call F            → 弹出 F 的参数个数个，push(CALL(F, args))
遇到 cmp               → b=pop, a=pop, st.push({a.text + " <=> " + b.text, CMP})
遇到 and               → b=pop, a=pop, st.push({a.text + " && " + b.text, AND})
遇到 bge/ble/... + 目标 → b=pop, a=pop, 生成 "if (a OP b) goto TARGET"
```

这样就能把条件链直接渲染成文本。

## 六、验证用例

### 牧场上方出口（`0x02B0`，脚本 #172）

期望显示：

```
if (facing != 1) return;

if (cond063() != 1) {
    talkBegin(); talkDisplay(0);       // "不能骑着马外出、"
    setActorFacing(0, 0); setActorFacing(44, 0);
    setActorAnim(0, 238); setActorAnim(44, 1918);
    actor_00A(0, 64, 1); actor_00A(44, 64, 1);
    actor_00C(0);
    return;
}

if (!(func03F() == 0 && func040() == 3)) {
    talkBegin(); talkDisplay(1);       // "不能抱着鸡外出、"
    ...
    return;
}

fadeOut(2, 1);
SET_MAP(7, 104, 496);
setActorPosition(0, 104, 496, 1);

if (var(301) == 0
    && mem[3] == 1     // 春
    && mem[0] == 0     // 第一年
    && mem[1] == 30    // 30 日
    && mem[2] >= 9 && mem[2] < 19   // 9:00-18:59
    && getActorLocation(1) != 7
    && getActorLocation(2) != 7
    && getActorLocation(3) != 7
    && getActorLocation(4) != 7
    && getActorLocation(7) != 7
    && getActorLocation(6) != 7
    && getActorLocation(18) != 7) {
    var_write(301, 1);
    PLAY_SCRIPT(796);
}

fadeIn(2, 1);
```

（wiki 对照：第一年春30日 am9:00-pm7:00，镇西南，从牧场上方出去 → 凯伊出场 ✓）
---

## 七、【重要更正】脚本函数表基址

```
正确基址: 0x0803F578
错误基址: 0x0803F574   ← 之前一直用的是这个，所有函数名都偏移了一位
```

验证：
```
id 0x016 → 0x0803F578 + 0x16*4 = 0x0803F5D0 → 0x0803FFB8
而 0x0803FFB8 是运行时断点抓到的 call 0x016 处理器 ✓
```

## 八、立绘相关函数（已确认）

| id | 参数 | 调用次数 | 参数范围 | 含义 |
|---|---|---:|---|---|
| `0x02C` | 1 | 3606 | 1-42 | **speaker(actorId)** 谁在说话 |
| `0x02F` | 1 | 5963 | 0-183 | **portrait(portraitId)** 立绘/表情 |
| `0x02D` | 1 | 13 | 0-106 | 未知（13 次，参数跳跃大） |

代码链：
```
0x02C → 0x080402A0 → 0x080125B4 → 0x08050BF4 → 0x080508DC
0x02F → 0x08040A90 → 0x08012630 → 0x08050BDC → 0x08050864   (有边界检查)
```

典型对话序列：
```
talkBegin()
fn2C(26)      ; 凯伊说话
fn2F(153)     ; 凯伊表情 153
talkClose(5)  ; 显示 STR 块第 5 条文本
talkBegin2()
```

## 九、动作脚本函数（演出用）

```
0x002  setActorPosition(actor, x, y, facing)   角色出现/站位
0x005  setActorFacing(actor, facing)
0x00A  actor_00A(actor, arg, speed)            角色移动
0x00B  actor_00B(actor, arg, speed)
0x00C  actor_00C(actor)                        移动结束
0x00D  setActorAnim(actor, animId)             动作/动画
0x00F  disableActor(actor)                     角色消失
0x014  getActorLocation(actor)                 查角色在哪张图
0x033  fadeOut(speed, type)
0x034  fadeIn(speed, type)
0x036  wait(frames)                            等待
0x037  PLAY_SCRIPT(scriptIndex)                播放另一段脚本
0x03D  var_read(varIndex) / var_read(slot, varIndex)
0x03E  var_write(varIndex, value)
```
## 十、文本相关脚本函数（已确认）

| id | 参数 | 行为 |
|---|---|---|
| `0x021` | STR 索引 | `talkClose(strIdx)` 显示文本并关闭对话框 |
| `0x022` | STR 索引 | 显示文本，速度 0x40 |
| `0x023` | STR 索引 | 显示文本（另一种速度） |
| `0x024` | STR 索引 | 显示文本（速度 0） |
| `0x02D` | STR 索引 | 显示文本，无速度参数（菜单用） |
| `0x02C` | 角色 id 1-42 | 设置说话者 |
| `0x02F` | 立绘 id 0-183 | 设置立绘/表情 |

### 字符串解析流程（0x022 / 0x02D 共用）

```asm
pop → r3                    ; 字符串索引
r0 = [engine+0x10]          ; 字符串数量
cmp r3, r0
bhi 用默认字符串 0x080F9750
r1 = [engine+0x14]          ; 字符串偏移表
r0 = table[r3]
r1 = [engine+0x18] + r0     ; 字符串地址
```

引擎结构（补充）：
```
+0x08  pc
+0x10  字符串数量
+0x14  字符串偏移表
+0x18  字符串数据基址
+0x24  栈（100 项）
+0x1B4 栈指针
+0x34C vtable（+0x10 = usercommand 分发器）
+0x354 场景对象指针
```

### 0x02D 的实例

脚本 #1031（0x08645750，CODE 9908 字节，113 条字符串）是**分页菜单**：

```
#1031 @13    arg=0    "想怎么样？"
#1031 @49    arg=1    "提升爱情度"
#1031 @1453  arg=22   "１／１１"
#1031 @2253  arg=34   "２／１１"
...
#1031 @9130  arg=106  "１１／１１"
```

每个调用点前都是 `b 0x2630` 跳到公共位置，再 `push8 XX; call 0x02D`。

## 十一、编辑器里的文本显示建议

遇到 `0x021 / 0x022 / 0x023 / 0x024 / 0x02D` 时，
**直接把参数字符串解码后内联显示**：

```
 183  call 0x021 talkClose(0)     ; "不能骑着马外出、"
 176  call 0x02C speaker(5)       ; 说话者 = 5
 169  call 0x02F portrait(177)    ; 立绘 = 177
 183  call 0x021 talkClose(0)     ; "凯伊哥哥！！"
```
## 十二、四个文本函数的精确差异（实测）

| id | 调用次数 | 参数 | 显示函数 | 速度参数 |
|---|---:|---:|---|---|
| `0x021` | 6381 | 1 | `0x0801255C` | **0x100**（最慢，标准） |
| `0x022` | 322 | 1 | `0x0801255C` | **0x40**（快 4 倍） |
| `0x023` | 438 | 1 | `0x0801255C` | **0**（瞬间） |
| `0x02D` | 13 | 1 | `0x080125F0` | 无（菜单专用） |

三者调用同一个 `0x0801255C(obj, strPtr, speed)`，只差第三个参数：

```asm
; 0x021
804028e: movs r2, #128
8040290: lsls r2, r2, #1      ; r2 = 0x100
8040292: bl   0x0801255C

; 0x022
80401f2: movs r2, #64         ; r2 = 0x40
80401f4: bl   0x0801255C

; 0x023
8040240: movs r2, #0          ; r2 = 0
8040242: bl   0x0801255C
```

### 修正命名

```
0x021  talkDisplay(strIdx)         标准速度 0x100   （调用 6381 次，最常用）
0x022  talkDisplayFast(strIdx)     快速 0x40
0x023  talkDisplayInstant(strIdx)  瞬间 0
0x02D  talkTextMenu(strIdx)        菜单文本（另一个函数 0x080125F0）
```

之前把 `0x021` 叫 `talkClose` 是错的 —— 它才是普通对话。

### 0x024 不是文本函数

```
0x024  调用 39 次，参数个数 = 4
```

其他四个都是 1 个参数，只有它是 4 个。与文本无关。

### 与 EventScripts.txt 的编号偏移

| 文档（美版） | 速度 | 实测（中文版） |
|---|---|---|
| talkDisplay_022 | 0x100 | **0x021** |
| talkDisplay_023 | 0x40 | **0x022** |
| talkDisplay_024 | 0 | **0x023** |

**中文版的脚本函数编号整体比美版文档少 1。**

编辑器必须用中文版实测的编号，不能直接用文档的。