# 任务：地图编辑器 第二阶段（事件系统 + 切图）

> 本文是 `MAP_EDITOR_PROMPT.md`（第一阶段）的续篇。
> 第一阶段已完成：打开 ROM、自动定位地图表、解压、渲染、分层、双击瓦片。
> 本文只写**新增内容**和**这一阶段要做的事**。

---

## 一、第一阶段之后新解出来的东西

### 1.1 地图切换系统（已在 mGBA 运行时验证）

```
地图对象（CN 版固定地址）
  0x02005CF8 +0x00  上一张地图 id
  0x02005CF8 +0x04  当前地图 id
  0x02005CF8 +0x08  玩家 X (Q16.16, 右移16=像素)
  0x02005CF8 +0x0C  玩家 Y (Q16.16)
```

```
切图函数
  0x080A5198   LoadMap(self, ?, ?, ?)
                内部先用 vtable[self->[0x90]+24] 算出目标地点
                写入 [self+4]
                再 GetMapEntry(地点) 并加载
  0x080A6078   4 条指令的薄包装，转发到 0x080A5198
  0x0803A638   地点解析器（8 个调用者，内含 if 链转换）
```

实测：从北矿石镇往北走，地图号 4 → 10，落点 (212, 224) 像素。

### 1.2 脚本门的切图指令

```
call 0x016 (location, x, y)   ← 切图（这是唯一随目标变化的调用）
call 0x002 (0, x, y, facing)  ← setActorPosition，玩家落点
```

location → 地图表序号：
```
室内: map = location + 10
  已验证: 12→22(酒馆) 15→25(杂货屋) 19→29(诊所) 21→31(教堂)
户外: map = 地区号 + (冬天 ? 1 : 0)
```

### 1.3 地图表前 16 项是季节成对的户外图

```
0/1    牧场（夏/冬）
2/3    田地
4/5    北矿石镇
6/7    玫瑰广场
8/9    海滩
10/11  森林
12/13  山坡
14/15  山左侧
```

偶数 = 正常季，奇数 = 冬季。

### 1.4 事件脚本 VM（完整操作码表）

脚本容器：
```
RIFF + size
  "SCR "
    "CODE" + len + [u32 操作码长度][字节码]
    "STR "  + len + [u32 ?][u32 ?][文本][0x05 0x00]
```

操作码（37 个，0x00-0x24）：
```
00 nop        01 equ        02 addequ     03 subequ
04 mulequ     05 divequ     06 modequ     07 add
08 sub        09 mul        0A div       0B mod
0C and        0D or         0E inc       0F dec
10 neg        11 not        12 cmp       13 pushm imm
14 popm imm   15 dup        16 pop       17 push imm
18 b imm      19 blt        1A ble       1B beq
1C bne        1D bge        1E bgt       1F bi
20 end        21 call imm   22 push16 imm 23 push8 imm
24 select imm
```

**操作数长度（实测 1328 个脚本全部完美解析）：**
```c
int op_size(int op) {
    switch (op) {
    case 0x13: case 0x14: case 0x17: return 5;   // pushm/popm/push 立即数 4 字节
    case 0x18: case 0x19: case 0x1A: case 0x1B:
    case 0x1C: case 0x1D: case 0x1E: case 0x21: case 0x24: return 5;
    case 0x22: return 3;
    case 0x23: return 2;
    default: return 1;
    }
}
```

操作数编码：首字节 bit7=0 表示值是 7 位立即数；bit7=1 表示后面跟 4 字节 u32。

### 1.5 事件 id → 脚本

```
scriptTableBase = 0x080F8230   (CN 版, 1329 项)
scriptPtr = readU32(scriptTableBase + (eventId/2)*4)
```

事件 id 来源：地形属性的高 16 位。
```c
u8  idx  = terrainMap[y*width + x];
u32 attr = terrainData[idx];
u16 eventId = attr >> 16;          // 0 = 无事件
u16 low16   = attr & 0xFFFF;       // 0/1/2 = 普通；其他且在边界 = 边缘出口
```

### 1.6 脚本函数名（`call` 的参数）

```
0x002 setActorPosition(actor, x, y, facing)   ← 4 个参数
0x003 getActorX(actor)
0x004 getActorY(actor)
0x005 setActorFacing(actor, facing)
0x006 getActorFacing(actor)
0x00D setActorAnim(actor, anim)
0x00F disableActor(actor)
0x014 getActorLocation(actor)
0x016 SET_MAP(location, x, y)                 ← 3 个参数，切图！
0x017 camera2(location, x, y)                 ← 3 个参数
0x019 playBgm(start, song)
0x01B playSong(start, song)
0x01C stopAllSounds()
0x01F talkBegin()
0x020 talkBegin2()
0x021 talkClose()
0x022/0x023/0x024 talkDisplay(string)
0x03D 场景布置（参数个数不定）
0x03E / 0x03F 未知，0x03F 包 0x0804A3F8
0x07C 未知（1 个参数，实测值为 17/18）
```

函数分发表：`0x0803F574`（328 项）。

### 1.7 中文文本解码

```
字模基址   0x752E7C   （文件偏移）
字模间距   24 字节，16x12，1bpp
码表位置   0x77B76C … 0x77F4C0，7850 个 u16
码 → 字模: 
  if (0x81 <= hi <= 0x9F) k = (hi-0x81)*189 + (lo-0x40);
  if (0xE0 <= hi <= 0xEA) k = (hi-0xC1)*189 + (lo-0x40);
  glyph = u16[0x77B76C + k*2];  0xFFFF = 无字
字模 → 汉字: analysis/glyph_map_ocr.csv（index,char）
```

文本终止符是 `0x05 0x00`；`0x0D` 是换行。

OCR 码表有少量错字（例如「门锁㎎了」应为「门锁上了」），已标出。

---

## 二、这一阶段要做的功能

### 2.1 事件浏览视图

在事件叠加模式下双击一个事件格，除了现有的 id/脚本地址，增加：

```
事件 id    0x02E8
脚本索引   372  (eventId / 2)
脚本地址   0x08519C40
文本       门锁上了···
切图目标   → 地图 25（杂货屋）坐标 (144, 320)
```

### 2.2 脚本反汇编窗口

用 1.4 的操作码表把 CODE 块反汇编成列表，每行显示：
```
偏移  操作码    参数
0     push8     0
2     call      0x006 getActorFacing
7     push8     1
9     cmp
10    beq       22
```

`call` 指令要显示函数名（用 1.6 的表）。

`call 0x016` 那一行要**高亮**，并在右侧显示 `→ 地图 N`。

### 2.3 全部事件列表

左侧或独立面板列出 1328 个脚本：

```
编号   事件id   地址        文本                  切图
372    0x02E8   0x08519C40  门锁上了···           → 25
373    0x02E9   0x0851B2F8  门锁上了···           → 29
374    0x02EC   0x0851C0F0  门锁上了···           → 31
```

支持搜索（按文本或 id），点击跳转到对应地图的事件格。

### 2.4 地图名管理

现在可以给地图起名了。建议内置一份默认名（见 1.3 的季节配对），允许用户覆盖。

室内名称可以从事件文本推断（例如某地图的事件里有「杂货屋」字样），也可以让用户手填。

### 2.5 JSON 导出

导出 `events.json` 供外部使用：

```json
{
  "rom": "HMCN.gba",
  "mapTable": "0x08105A24",
  "scriptTable": "0x080F8230",
  "scripts": [
    {
      "index": 372,
      "eventId": 744,
      "address": "0x08519C40",
      "text": ["门锁上了···"],
      "setMap": { "location": 15, "map": 25, "x": 144, "y": 320 },
      "calls": [
        { "offset": 2, "func": 6, "name": "getActorFacing", "args": [0] },
        { "offset": 1080, "func": 22, "name": "SET_MAP", "args": [15, 144, 320] }
      ]
    }
  ]
}
```

---

## 三、参考文件（都已生成，直接读）

| 文件 | 内容 |
|---|---|
| `analysis/events_summary.txt` | **79,347 行**：每个脚本的文本 + 调用序列 + 切图目标 |
| `analysis/events_all.txt` | **380,013 行**：完整字节码反汇编 |
| `analysis/glyph_map_ocr.csv` | 字模索引 → 汉字（OCR 结果，98.4% 覆盖） |
| `analysis/maps3/` | 62 张地图的正确渲染（对照用） |
| `analysis/map_table_addresses.txt` | 全部 66 条地图表项地址 |
| `analysis/location_table.txt` | 63 个带切图的脚本 → location 值 |
| `ref/FOMT-DOC-master/EventScripts.txt` | **VM 说明书的权威来源** |
| `ref/FOMT-DOC-master/tools/functions.mary` | 脚本函数名表 |
| `ref/FOMT-DOC-master/Entities.txt` | 地点 id 说明（000=母亲山, 00F=商店内部, 01D=玩家家…） |
| `ref/fomt/tools/scripts/decompress.py` | 解压算法（第一阶段已移植） |

---

## 四、验证用例（必须全部正确）

| 脚本 | 文本 | 切图 |
|---|---|---|
| 372 | 门锁上了··· | location 15 → 地图 25 |
| 373 | 门锁上了··· | location 19 → 地图 29 |
| 374 | 门锁上了··· | location 21 → 地图 31 |
| 2 | 病已经治好了！ | 无切图 |
| 3 | 什么也没发生、 | 无切图 |
| 11 | 啊。这儿的牛牛 / 总是那么健康、 | 无切图 |

全部 1328 个脚本必须能解析到结尾（不能中途错位）。

---

## 五、还没解决的问题

### 5.1 边缘出口 id → 目标地图

边缘出口（地形低 16 位非 0/1/2，且在地图边界）不走脚本。

地图 4/5 的出口 id：
```
0x0238  上边 x160-162
0x05F4  下边 x10-15
0x05EC  下边 x155-159
```

**id → 目标地图的映射还没找到。** 试过：
- `id/2` → 脚本表（能取到脚本，但里面没有 `call 0x016`）
- `id` 直接 → 只有 0x0238(=568) 在范围内
- 各种 (源地图, x, y, 目标) 记录搜索 → 无结果

**建议**：这一阶段先只显示 exit id，不显示目标。

### 5.2 `0x0803A638` 的转换逻辑

这是个地点解析器，内含 if 链：

```asm
803a640: r1 = 源地点 - 52
803a644: if ((源地点-52) > 511) 走另一条路径
803a64c: if (源地点 > 307) { r4 = 源地点 - 308; r0 = 1 }
         else              { r4 = 源地点 - 52;  r0 = 0 }
803a664: if (r4 == 0) return 56
803a66c: if (r4 == 9 && r0 == 1) return 61
803a678: if (func_080D0706(r4, 5) == 0) return 57
...
```

**静态展开这张 if 链就能得到完整的地点转换表**，不用再断点。

### 5.3 `call 0x07C` 的语义

1 个参数，实测值为 17/18。不是切图。用途未知。

---

## 六、实现顺序建议

1. **脚本解析模块**（CODE/STR 拆分 + 反汇编）—— 先用 C++ 复现 `events_summary.txt` 的内容，和现有文件逐行比对
2. **文本解码模块**（码表 + glyph_map_ocr.csv 打包进程序）
3. **事件格双击 → 显示文本 + 切图目标**
4. **脚本反汇编窗口**
5. **事件列表 + 搜索**
6. **JSON 导出**
7. （可选）静态展开 `0x0803A638`

第 1 步最关键：拿 `events_summary.txt` 当基准，输出必须一致。

---

## 七、注意事项

- 中文码表 `glyph_map_ocr.csv` 是 OCR 结果，**有少量错字**，不要当成权威；显示时保留原样即可
- 脚本的 `STR` 块可能有多个字符串（首个 u32 是数量，后面是偏移表），简单的脚本只有 1 条
- `call 0x03D` 的参数个数不定，反汇编时**不要假设**，原样列出即可
- 事件 id 是**偶数**，脚本索引 = eventId / 2
- 地形属性低 16 位为 0 才可通行；非 0 且非 1/2 且在地图边界 = 边缘出口
- 地图表 62-65 项是无效条目（layer3 为空），要跳过
---

## 十、【重要更正】location → 地图的转换

第一阶段我用的是 `map = location + 10`，**这是错的**。

真正的转换函数是 **`0x0803A638`**：

```
0x0803A638(location)
  ├─ location > 51  → 走另一条分支（52..563 的映射）
  └─ location <= 51 → handler = u32[0x0803A6B0 + location*4]
                       返回 handler(r4) 的值
```

验证（三个已知门）：

| location | handler | 返回 | 实际地图 |
|---:|---|---:|---:|
| 15 | 0x0803A83E | 25 | 25 杂货屋 ✅ |
| 19 | 0x0803A84E | 29 | 29 诊所 ✅ |
| 21 | 0x0803A832 | 22 | 22 酒馆 ✅ |

**注意 21 → 22，不是 31。** 用 `+10` 会把 12 和 21 弄反。

完整的 location → 地图 表见 `analysis/loc_to_map.txt`。

### 切图的完整链路

```
描述符 { location(10位), x, y }       5 字节，紧凑位域
   ↓
0x080A5114 Warp(dest, descriptor)
   ├─ dest->loc = descriptor[0] & 0x3FF
   ├─ dest->x   = ((u16@d+2 & 0x3FF) << 6) | (d[1] >> 2)
   ├─ dest->y   = ((u16@d+4 & 0x3FF) << 6) | (d[3] >> 2)
   └─ vtable[0x14](dest)   → 0x080A6078 → 0x080A5198
         ↓
0x080A5198 LoadMap
   ├─ 0x0803A638(dest->loc) → 真实地图号
   ├─ dest->map = 返回值          ← 写入 0x02005CFC
   └─ GetMapEntry(dest->map) 并解压加载
```

### 脚本门的调用点

```
call 0x016 (location, x, y)   → 构造描述符 → 0x080A5114
call 0x002 (0, x, y, facing)  → 设置玩家落点
```

脚本里 `call 0x016` 的第一个参数就是描述符里的 `location`。

### 出口格的判断

```asm
8019a00: r0 = [descriptor] (u16)
8019a02: r0 = (r0 << 22) >> 22    ; 取低 10 位
8019a06: cmp r0, #2                ; ★ 和 2 比较
8019a08: beq 跳过                  ; <= 2 不是出口
```

地形属性低 16 位 > 2 的格子才当出口处理。
