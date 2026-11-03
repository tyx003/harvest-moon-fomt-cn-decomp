# 任务：地图编辑器 第四阶段（事件系统可读化 + 编辑）

> 承接 `MAP_EDITOR_PROMPT.md`（一阶段）、`MAP_EDITOR_PROMPT_STAGE2.md`（二阶段）、`MAP_EDITOR_PROMPT_STAGE3.md`（三阶段）。
> 本文只写新增内容和这一阶段要做的事。

---

## 零、【必须先修】脚本函数表基址错了

```
错误: 0x0803F574      ← 三阶段文档里写的，会导致所有函数名错一位
正确: 0x0803F578
```

验证：
```
id 0x016 → 0x0803F578 + 0x16*4 = 0x0803F5D0 → 0x0803FFB8
0x0803FFB8 是运行时断点抓到的 SET_MAP 处理器 ✓
```

**编辑器现在显示的函数名大概率整体错一位，先改这个再往下做。**

另外一个事实：**中文版的脚本函数编号比美版 EventScripts.txt 文档整体少 1。**

```
文档 talkDisplay_022 (速度 0x100)  →  中文版 0x021
文档 talkDisplay_023 (速度 0x40)   →  中文版 0x022
文档 talkDisplay_024 (速度 0)      →  中文版 0x023
```

**以本文的实测表为准。**

---

## 一、脚本函数名表（中文版，实测）

```c
// 格式: id  名称(参数)  参数个数  说明
0x002  setActorPosition(actor, x, y, facing)   4   角色出现/站位
0x003  getActorX(actor)                        1
0x004  getActorY(actor)                        1
0x005  setActorFacing(actor, facing)           2
0x006  getActorFacing(actor)                   1
0x007  setActorUnk21(actor, v)                 2
0x00A  actor_00A(actor, arg, speed)            3   角色移动
0x00B  actor_00B(actor, arg, speed)            3
0x00C  actor_00C(actor)                        1   移动结束
0x00D  setActorAnim(actor, animId)             2   动作/动画
0x00F  disableActor(actor)                     1   角色消失
0x013  opposite(facing)                        1
0x014  getActorLocation(actor)                 1   角色在哪张图
0x016  SET_MAP(loc, x, y)                      3   切图
0x017  camera2(loc, x, y)                      3
0x019  playBgm(start, song)                    2
0x01A  stopBgm()                               0
0x01B  playSong(start, song)                   2
0x01C  stopAllSounds()                         0
0x01E  talkEnd()                               0
0x01F  talkBegin()                             0
0x020  talkBegin2()                            0
0x021  talkDisplay(strIdx)                     1   速度 0x100（标准）  6381 次调用
0x022  talkDisplayFast(strIdx)                 1   速度 0x40           322 次
0x023  talkDisplayInstant(strIdx)              1   速度 0              438 次
0x024  func024(a, b, c, d)                     4   非文本               39 次
0x02C  speaker(actorId)                        1   说话者  参数 1-42   3606 次
0x02D  talkTextMenu(strIdx)                    1   菜单文本             13 次
0x02F  portrait(portraitId)                    1   立绘/表情 参数 0-183 5963 次
0x033  fadeOut(speed, type)                    2
0x034  fadeIn(speed, type)                     2
0x036  wait(frames)                            1
0x037  PLAY_SCRIPT(scriptIndex)                1   播放另一段脚本
0x03D  var_read(varIndex)                      1
       var_read(slot, varIndex)                2   写进 VM 内存槽
0x03E  var_write(varIndex, value)              2
0x03F  cond03F()                               0   条件检查（含义未知）
0x040  cond040()                               0   返回 0-3（疑似手持物）
0x063  cond063()                               0   条件检查（含义未知）
0x080  x080(actor)                             1
0x134  mineInit(mineType, arg)                 2   矿洞初始化
```

### 立绘和说话者

```
0x02C speaker(actorId)      参数范围 1-42   （NPC 角色 id）
0x02F portrait(portraitId)  参数范围 0-183  （立绘表，183 个）
```

代码链：
```
0x02C → 0x080402A0 → 0x080125B4 → 0x08050BF4 → 0x080508DC
0x02F → 0x08040A90 → 0x08012630 → 0x08050BDC → 0x08050864   ← 有边界检查
```

---

## 二、全局变量名（已确认）

```
var(0)    季节    1=春 2=夏 3=秋 4=冬
var(1)    年      0=第一年
var(2)    日      1-30
var(3)    小时    0-23
var(301)  事件 796（凯伊登场）完成标志   1=触发过 2=已完成
```

### var_read 的两种形式

```
var_read(varIndex)              1 参数：读出变量（留在栈上）
var_read(slot, varIndex)        2 参数：mem[slot] = var(varIndex)
```

例（脚本 #172）：
```asm
push8 0 / push8 1 / call 0x03D    →  mem[0] = var(1)  = 年
push8 1 / push8 2 / call 0x03D    →  mem[1] = var(2)  = 日
push8 2 / push8 3 / call 0x03D    →  mem[2] = var(3)  = 小时
push8 3 / push8 0 / call 0x03D    →  mem[3] = var(0)  = 季节
```

---

## 三、反汇编器（修正版）

### 操作数长度

```c
int opSize(int op) {
    switch (op) {
    case 0x13: case 0x14: return 5;   // pushm/popm   4 字节操作数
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

### 语义

```
push8/push16/push/pushm   压栈
pop / popm                出栈
dup                       复制栈顶
equ                       mem[次顶] = 栈顶，并回写次顶
cmp                       弹出两个，压入 (a <=> b)  结果 -1/0/+1
and / or                  逻辑与/或
add/sub/mul/div/mod       算术（栈上是字符串，直接拼）
b   T                     无条件跳
blt/ble/beq/bne/bge/bgt T 弹出比较结果，按条件跳
call F                    调用脚本函数 F
end                       结束
```

**`cmp` + `beq T` = `if (a == b) goto T`**

---

## 四、条件渲染（核心）

### 4.1 表达式栈

```c
struct Expr { std::string text; };
std::vector<Expr> st;

// push8 N      → st.push(to_string(N))
// push16 N     → st.push(to_string(N))
// pushm mem[X] → st.push("mem[" + X + "]")
// call F       → 弹出 F 的参数个数个，st.push(Name(F) + "(" + args + ")")
// cmp          → b=pop, a=pop, st.push("(" + a + " <=> " + b + ")")
// add          → b=pop, a=pop, st.push(a + " + " + b)
// sub/mul/...  同理
// and          → b=pop, a=pop, st.push("(" + a + " && " + b + ")")
// or           → 同理，用 " || "
```

### 4.2 五种条件模式

**模式 1：`if (expr == N)`**
```asm
<压栈 expr>
push8  N
cmp
beq    TARGET
```
→ 渲染 `if (expr == N) { ... }`

**模式 2：布尔物化（折叠掉）**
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
```
→ 折叠成 `(expr != 0)`

**模式 3：`&&` 链**
```asm
<布尔1>
<布尔2>
and
<布尔3>
and
...
beq    FAIL
```
→ `if (b1 && b2 && b3) { ... }`

**模式 4：比较 `>=` / `<`**
```asm
pushm mem[2]
push8  9
bge    L1
push8  0
b      L2
L1:
push8  1
L2:
```
→ `mem[2] >= 9`

**模式 5：不等于 `!=`**
```asm
push8  1
call   0x014        ; getActorLocation(1)
push8  7
cmp
bne    L1
push8  0
b      L2
L1:
push8  1
L2:
```
→ `getActorLocation(1) != 7`

### 4.3 结构还原

把 `beq TARGET` 转成嵌套块：

```
扫描一遍记录所有跳转目标 → 得到基本块
每个 "cmp/and + 条件跳转" 变成一个 if 的开头
TARGET 是该 if 的结束点
`end` 或者跳到函数尾 → return
```

### 4.4 文本内联

遇到 `0x021 / 0x022 / 0x023 / 0x02D`，把参数当作 STR 索引，
**解码后直接显示在行尾**：

```
 176  call 0x02C speaker(5)      ; 说话者 = 5
 169  call 0x02F portrait(177)   ; 立绘 = 177
 183  call 0x021 talkDisplay(0)  ; 「凯伊哥哥！！」
```

字符串解码见 `MAP_EDITOR_PROMPT_STAGE2.md` 1.7 节。

---

## 五、UI 设计

### 5.1 事件详情面板（三块）

```
┌─ 概要 ────────────────────────────────────┐
│ 出口 0x02B0  (37,4)-(47,5)  22 格          │
│ 脚本 #172   0x08502EC8   684 字节          │
│ 切图 → 南矿石镇 (loc 7)  落点 (104, 496)   │
│ 剧本 → #796「凯伊哥哥！！」                │
└───────────────────────────────────────────┘
┌─ 条件 ────────────────────────────────────┐
│ if (facing == 1) { ... return; }           │
│ if (cond063() != 1) {                      │
│     提示「不能骑着马外出、」; return;       │
│ }                                          │
│ if (func03F() == 0 && func040() == 3) {...}│
│ SET_MAP(7, 104, 496);                      │
│ if (var(301) == 0                          │
│     && mem[3] == 1    // 春                │
│     && mem[0] == 0    // 第一年            │
│     && mem[1] == 30   // 30 日             │
│     && mem[2] >= 9 && mem[2] < 19          │
│     && getActorLocation(1) != 7            │
│     ...) {                                 │
│     PLAY_SCRIPT(796);                      │
│ }                                          │
└───────────────────────────────────────────┘
┌─ 反汇编（默认折叠）───────────────────────┐
└───────────────────────────────────────────┘
```

### 5.2 交互

| 操作 | 效果 |
|---|---|
| 点击条件行 | 高亮反汇编里对应的 `cmp` / `beq` |
| 点击 `PLAY_SCRIPT(796)` | 跳到脚本 #796 的事件视图 |
| 点击 `SET_MAP(7,104,496)` | 跳到目标地图并定位落点 |
| 点击 `talkDisplay(0)` | 弹出完整文本 |

### 5.3 剧本预览

把 `0x02C / 0x02F / 0x021` 三连解析成对话列表：

```
#796 凯伊登场
  [说话者 5] 「凯伊哥哥！！」              立绘 177
  [说话者 3] 「我们很久没见了、你上次到镇里来是在夏天吧、」  立绘 8
  [说话者 26]「啊、海之家后天就开了。有空就过来吧、」      立绘 153
  ...
```

---

## 六、验证用例

### 用例 1：牧场上方出口（脚本 #172）

期望渲染：

```c
if (facing != 1) return;

if (cond063() != 1) {
    talkBegin();
    talkDisplay(0);                  // 「不能骑着马外出、」
    setActorFacing(0, 0);
    setActorFacing(44, 0);
    setActorAnim(0, 238);
    setActorAnim(44, 1918);
    actor_00A(0, 64, 1);
    actor_00A(44, 64, 1);
    actor_00C(0);
    return;
}

if (!(func03F() == 0 && func040() == 3)) {
    talkBegin();
    talkDisplay(1);                  // 「不能抱着鸡外出、」
    ...
    return;
}

fadeOut(2, 1);
SET_MAP(7, 104, 496);
setActorPosition(0, 104, 496, 1);

if (var(301) == 0
    && mem[3] == 1 && mem[0] == 0 && mem[1] == 30
    && mem[2] >= 9 && mem[2] < 19
    && getActorLocation(1) != 7 && getActorLocation(2) != 7
    && getActorLocation(3) != 7 && getActorLocation(4) != 7
    && getActorLocation(7) != 7 && getActorLocation(6) != 7
    && getActorLocation(18) != 7) {
    var_write(301, 1);
    PLAY_SCRIPT(796);
}

fadeIn(2, 1);
```

对照 wiki：**第一年春 30 日 am9:00-pm7:00，镇西南，从牧场上方出去 → 凯伊出场** ✓

### 用例 2：农场下出口（脚本 #166）

简短，无剧本：

```c
if (facing != 1) return;
fadeOut(2, 1);
SET_MAP(3, 168, 24);
setActorPosition(0, 168, 24, 1);
fadeIn(2, 1);
```

### 用例 3：北镇 → 广场（脚本 #379，2236 字节）

有大段剧本分支，`PLAY_SCRIPT` / `func037` 调用 19 次。

---

## 七、编辑功能（本阶段可选）

### 7.1 加一条新的传送

```
1. 在地形里放出口格：
     terrainMap[y*w+x] = 某个空闲索引
     terrainData[该索引] = exitId        // 高16位 = 0
     要求 exitId > 2 且是 4 的倍数

2. 脚本表 [exitId/4] 指向新脚本
     0x080F8230 + (exitId/4)*4 = 新脚本地址

3. 新脚本写到 ROM 空闲区 0x087BB100+
```

**脚本表没有空位**（1329 项只有索引 0 是空），所以要顶掉一个未使用的事件 id。

未使用的事件 id 有 966 个，见 `analysis/free_event_ids.txt`。

### 7.2 新脚本模板（26 字节）

```
23 0F            push8  <loc>
22 90 00         push16 <x>
22 40 01         push16 <y>
21 16 00 00 00   call 0x016 SET_MAP
23 00            push8 0          (玩家)
22 90 00         push16 <x>
22 40 01         push16 <y>
23 01            push8 <facing>
21 02 00 00 00   call 0x002 setActorPosition
23 02            push8 2
23 01            push8 1
21 34 00 00 00   call 0x034 fadeIn
20               end
```

外面还要包 RIFF 头：
```
"RIFF" + size + "SCR " + "CODE" + len + [u32 opLen] + 字节码
```

### 7.3 改现有出口的目标

**不能只改一个格子** —— 出口 id 是地图共享的。
要单独改，就得换成一个新 exitId + 新脚本。

---

## 八、实现顺序

1. **修表基址** `0x0803F578`（5 分钟，但影响全局）
2. **符号化反汇编**：函数名 + 参数 + 文本内联
3. **文本内联**：解 STR 块，`talkDisplay(n)` 后面显示文本
4. **条件折叠**：表达式栈 + 五种模式
5. **结构还原**：`beq` → `if` 嵌套
6. **剧本预览**：`speaker/portrait/talkDisplay` 三连 → 对话列表
7. **编辑功能**（可选）

第 1、2 步做完，可读性就能从"看天书"变成"能看懂"。

---

## 九、注意事项

- **表基址 0x0803F578**，不是 0x0803F574
- **中文版函数编号比美版文档少 1**
- `pushm`/`popm` 是 4 字节操作数
- `talkDisplay` 的 4 个变体靠速度参数区分（0x100 / 0x40 / 0 / 无）
- `0x024` 不是文本函数（4 个参数）
- `var_read` 有 1 参数和 2 参数两种形式
- 出口格可能在地图内部，不一定在边界
- 条件里的 `mem[]` 是脚本 VM 的内存数组（100 项），不是全局变量
- 全局变量用 `var(N)` 表示
---

## 勘误（2026-10-28，来自编辑器开发反馈 + 复核）

### 1. `0x17 push` 的操作数也是 4 字节

```
正确: 0x13 pushm / 0x14 popm / 0x17 push / 0x18-0x1E 跳转 / 0x21 call / 0x24 select → 5 字节
      0x22 push16 → 3 字节
      0x23 push8  → 2 字节
      其他       → 1 字节
```

验证：`0x17 = 5` 时 1328 个脚本全部合法（无非法操作码、无长度不符）；
`0x17 = 2` 时有 28 个脚本漂移。

例：`17 60 ea 00 00` = `push 0x0000EA60`（60000）

### 2. 文档里的条件极性写反了（脚本 #172）

```
错误: if (cond063() != 1) { 提示「不能骑着马外出」 }
正确: if (cond063() == 1) { 提示「不能骑着马外出」 }

错误: if (!(func03F() == 0 && func040() == 3)) { 提示「不能抱着鸡外出」 }
正确: if (func03F() == 0 && func040() == 3) { 提示「不能抱着鸡外出」 }
```

推导：
```
cmp 产生 (a <=> b)，beq 在结果 == 0（即 a == b）时跳转。
之后的 push8 0 / b / push8 1 是布尔物化，beq 在该布尔为 0 时跳。
所以「条件成立 → 执行块体」。
```

**通用规则：`cmp` + `beq TARGET` 后面紧跟的块体，是条件成立时执行的。**

### 3. 脚本 #166 的两处常量

```
朝向比较:      #166 是 cmp 0    （#172 才是 cmp 1）
落点朝向:      #166 是 setActorPosition(0, 168, 24, 0)   不是 1
```

字节码：
```
#166: 23 00 | 21 06 00 00 00 | 23 00 | 12 | ...
#172: 23 00 | 21 06 00 00 00 | 23 01 | 12 | ...
                                   ↑ 差别在这里
```

### 4. 未文档化操作码不再出现

修正 `0x17` 后，28 个「含 0x6A/0x43/0x7D 等非法操作码」的脚本全部消失。
之前那些是解析漂移，不是新操作码。