# 出口脚本详解：牧场 → 南矿石镇

## 基本信息

```
源地图    牧场 (map 0/1)
出口格    0x02B0   (37,4)-(47,5)   22 格   ← 地图内部，不在边界
脚本索引  0x02B0 / 4 = 172
脚本地址  0x08502EC8   事件 id 0x0158
CODE      684 字节
目标地图  loc 7  →  南矿石镇 (map 6 夏 / 7 冬)
落点      (104, 496)
```

## 完整反汇编

```asm
   0  push8  0
   2  call   0x006 getActorFacing        ; → facing
   7  push8  1
   9  cmp                                ; facing == 1 ?
  10  beq    -> 22
  15  push8  0
  17  b      -> 24
  22  push8  1
  24  beq    -> 676                      ; 朝向不对 → 直接 end（防来回弹）

  29  call   0x063 cond063               ; 条件函数
  34  push8  1
  36  cmp
  37  beq    -> 49
  42  push8  0
  44  b      -> 51
  49  push8  1
  51  beq    -> 141                      ; cond063()==1 → 分支 B

  ── 分支 A（cond063() != 1）：只对话，不切图 ──
  56  call   0x01F talkBegin
  61  push8  0
  63  call   0x023 talkDisplay           ; 显示文本 0
  68  call   0x020 talkBegin2
  73  push8  0   / 75 push8 0   / 77  call 0x005 setActorFacing
  82  push8  44  / 84 push8 0   / 86  call 0x005 setActorFacing
  91  push8  0   / 93 push16 238  / 96  call 0x00D setActorAnim
 101  push8  44  / 103 push16 1918 / 106 call 0x00D setActorAnim
 111  push8  0   / 113 push8 64  / 115 push8 1 / 117 call 0x00A actor_00A
 122  push8  44  / 124 push8 64  / 126 push8 1 / 128 call 0x00A actor_00A
 133  push8  0   / 135 call 0x00C actor_00C
 140  end                                 ← ★ 不切图，直接结束

  ── 分支 B（cond063()==1）：再检查两个条件 ──
 141  call   0x03F func03F
 146  push8  0   / 148 cmp / 149 beq 161
 168  call   0x040 func040
 173  push8  3   / 175 cmp / 176 beq 188
 190  beq    -> 250                       ; func03F()!=0 且 func040()==3 → 继续
      …（否则 195-249 又一段对话 + end，同样不切图）

  ── 真正的切图 ──
 250  push8 0 / 252 push8 1 / 254 call 0x03D var_read   ; mem[?] = var(0)
 261  …      var(1)
 272  …      var(2)
 283  …      var(3)
 294  push8 2 / 296 push8 1 / 298 call 0x033 fadeOut
 303  push8 7                          ; ★ loc = 7 (南矿石镇)
 305  push8 104                        ; x
 307  push16 496                       ; y
 310  call 0x016 SET_MAP
 315  push8 0 / 317 push8 104 / 319 push16 496 / 322 push8 1
 324  call 0x002 setActorPosition

  ── 切图后的剧本条件 ──
 329  push16 301 / 332 call 0x03D var_read    ; var(301)
 337  push8 0 / 339 cmp / 340 beq 352
 354  pushm mem[3] / 359 push8 1 / 361 cmp / 362 beq 374   ; mem[3] == 1
 377  pushm mem[0] / 382 push8 0 / 384 cmp / 385 beq 397   ; mem[0] == 0
 400  pushm mem[1] / 405 push8 30 / 407 cmp / 408 beq 420  ; mem[1] == 30
 423  pushm mem[2] / 428 push8 9 / 430 bge 443             ; mem[2] >= 9
 445  pushm mem[2] / 450 push8 19 / 452 blt 465            ; mem[2] < 19
 469  push8 1 / 471 call 0x014 getActorLocation / 476 push8 7 / 478 cmp / 479 bne 491
 494  push8 2 / 496 call 0x014 getActorLocation / …
 519  push8 3 / …
 544  push8 4 / …
 569  push8 7 / …
 594  push8 6 / …
 619  push8 18 / …
      ; 以上全部是「某个 NPC 不在 map 7」的检查
 644  beq    -> 667                       ; 全部条件成立才往下
 649  push16 301 / 652 push8 1 / 654 call 0x03E var_write   ; var(301) = 1
 659  push16 796 / 662 call 0x037 SCRIPT_ACTION  ; ★ 播放剧本 796

 667  push8 2 / 669 push8 1 / 671 call 0x034 fadeIn
 676  end
```

## 结论

### 1. 出口脚本可能不切图

分支 A 和分支 B 都会 `end` 而不执行 `SET_MAP` ——
**这就是「特定条件下不是正常切图」的来源。**

条件：
```
facing == 1                       （否则 end）
cond063() == 1                    （否则走分支 A，对话后 end）
func03F() == 0 且 func040() == 3  （否则走另一段对话后 end）
```

### 2. 切图后可选播剧本

```
var(301) == 0
&& mem[3] == 1
&& mem[0] == 0
&& mem[1] == 30
&& 9 <= mem[2] < 19
&& NPC 1,2,3,4,7,6,18 都不在 map 7
→ var(301) = 1
→ call 0x037(796)    播放剧本 796
```

### 3. 剧本动作是 `call 0x037(id)`

`0x037` 的参数是剧本/事件 id。

## 操作码探明程度

| 项 | 状态 |
|---|---|
| 37 个操作码的名字 | ✅ 全部（来自 EventScripts.txt） |
| 37 个操作码的操作数长度 | ✅ 全部，1328 脚本完美解析 |
| 37 个操作码的语义 | ✅ 全部（栈机） |
| 脚本函数（`call` 的目标） | ⚠️ 328 个处理器里只命名了约 50 个 |

### 操作数长度（最终版）

```c
int opSize(int op) {
    switch (op) {
    case 0x13: case 0x14: return 5;   // pushm/popm  4 字节操作数
    case 0x17: return 2;              // push        1 字节
    case 0x18: case 0x19: case 0x1A: case 0x1B:
    case 0x1C: case 0x1D: case 0x1E: return 5;   // 跳转，4 字节目标
    case 0x21: return 5;              // call，4 字节函数 id
    case 0x22: return 3;              // push16
    case 0x23: return 2;              // push8
    case 0x24: return 5;              // select，4 字节
    default: return 1;
    }
}
```

### 还没命名的脚本函数（部分）

```
0x037  剧本动作（参数是事件 id）
0x03D  读全局变量
0x03E  写全局变量
0x03F  条件检查（未知具体含义）
0x040  条件检查（返回值 0-3，疑似手上拿的东西）
0x063  条件检查
0x00A  设置角色 X/Y 速度
0x00C  未知（单参数）
0x07D / 0x08A / 0x0F0  未知
0x134  矿洞初始化
```