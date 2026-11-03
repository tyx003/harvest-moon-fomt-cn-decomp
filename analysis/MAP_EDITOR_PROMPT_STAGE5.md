# Stage 5：精灵系统（立绘 / 小组件 / 动画）

> 全部数据已从 ROM 验证。中文版 ROM，SHA-1 `12671948b0aafa155237973fc709fc21348c07c7`。
> 美版对应地址见 §7。

---

## 一、统一格式：所有精灵都是同一种结构

立绘、物品图标、角色行走图、UI 元素、特效——**全部用同一个 "精灵定义" 格式**。

一个精灵定义在 ROM 里是一段连续数据：

```
u32 animCount
  动画表        animCount × 4 字节
u32 frameCount
  帧表          frameCount × 16 字节
u32 oamCount
  OAM 池        oamCount × 8 字节
u32 tileCount
  图块池        tileCount × 32 字节
u32 palCount
  调色板池      palCount × 32 字节
u32 affineCount
  旋转缩放池    affineCount × 8 字节
u32 insCount
  动画指令池    insCount × 4 字节
```

### 1.1 动画表（4 字节/条）

```c
struct Anim { u16 len; u16 start; };
// 该动画播放 len 条指令，从指令池的 start 开始
```

### 1.2 帧表（16 字节/条）

```c
struct Frame {
    u16 oamLen,   oamStart;    // OAM 池范围
    u16 tileLen,  tileStart;   // 图块池范围
    u16 colLen,   colStart;    // 调色板池范围
    u16 affLen,   affStart;    // 旋转缩放池范围（目前全是 0）
};
```

### 1.3 OAM 池（8 字节/条）

```c
struct OamEntry {
    u16 attr0;   // bit0-7   y（有符号 8 位）
                 // bit8     旋转缩放
                 // bit9     双倍尺寸/禁用
                 // bit10-11 模式（2 = 隐藏）
                 // bit12    马赛克
                 // bit13    256 色
                 // bit14-15 形状（0 方 1 横 2 竖）
    u16 attr1;   // bit0-8   x（有符号 9 位）
                 // bit12    水平翻转
                 // bit13    垂直翻转
                 // bit14-15 尺寸
    u16 attr2;   // bit0-9   tile 号（相对于帧的 tileStart）
                 // bit12-15 调色板号（相对于帧的 colStart）
    u16 pad;     // 恒为 0
};
```

形状 × 尺寸 → 像素：

```c
static const int SIZE_W[3][4] = {{8,16,32,64},{16,32,32,64},{8,8,16,32}};
static const int SIZE_H[3][4] = {{8,16,32,64},{8,8,16,32},{16,32,32,64}};
// shape = attr0 >> 14, size = attr1 >> 14
```

### 1.4 图块池（32 字节/条）

4bpp 线性，8×8 像素：

```c
// 每行 4 字节，每字节两个像素（低半字节在前）
uint8_t b = tile[y*4 + x/2];
int v = (x & 1) ? (b >> 4) : (b & 0xF);
// v == 0 表示透明
```

### 1.5 调色板池（32 字节/条）

```c
uint16_t c = readU16(palPool + idx*32 + i*2);   // i = 0..15
int r = c & 0x1F, g = (c >> 5) & 0x1F, b = (c >> 10) & 0x1F;
uint8_t R = (r << 3) | (r >> 2);   // 5 位扩到 8 位
uint8_t G = (g << 3) | (g >> 2);
uint8_t B = (b << 3) | (b >> 2);
```

### 1.6 动画指令池（4 字节/条）

```c
struct Ins { u16 frame; u16 time; };
// 播放 frame 号这一帧，持续 time 个时间单位
```

---

## 二、渲染一帧（核心算法）

```c
Image renderFrame(SpriteDef& def, int frameIndex) {
    Frame f = def.frames[frameIndex];

    // 1. 收集这一帧的所有片段，求包围盒
    struct Piece { int x, y, w, h, tile, pal; bool hf, vf; };
    vector<Piece> pieces;
    int x0=INT_MAX, y0=INT_MAX, x1=INT_MIN, y1=INT_MIN;

    for (int i = 0; i < f.oamLen; i++) {
        OamEntry o = def.oamPool[f.oamStart + i];
        if (((o.attr0 >> 10) & 3) == 2) continue;      // 禁用
        int shape = (o.attr0 >> 14) & 3;
        int size  = (o.attr1 >> 14) & 3;
        int w = SIZE_W[shape][size], h = SIZE_H[shape][size];
        int px = o.attr1 & 0x1FF; if (px >= 256) px -= 512;
        int py = o.attr0 & 0xFF;  if (py >= 128) py -= 256;
        pieces.push_back({ px, py, w, h,
                           f.tileStart + (o.attr2 & 0x3FF),
                           f.colStart  + ((o.attr2 >> 12) & 0xF),
                           (o.attr1 >> 12) & 1, (o.attr1 >> 13) & 1 });
        x0 = min(x0, px); y0 = min(y0, py);
        x1 = max(x1, px + w); y1 = max(y1, py + h);
    }
    if (pieces.empty()) return {};

    // 2. 建立画布
    Image img(x1-x0, y1-y0);
    img.fillTransparent();

    // 3. 逐片段贴图
    for (auto& p : pieces) {
        Palette pal = def.palettes[p.pal];
        int tw = p.w / 8, th = p.h / 8;
        for (int t = 0; t < tw*th; t++) {
            int tx = t % tw, ty = t / tw;

            // ★★ 关键：翻转是整个 OBJ 的翻转，不是只翻每个 tile 内部
            //    16x16 片段 = 2x2 个 tile，hflip 时左右两列 tile 也要交换
            int stx = p.hf ? (tw - 1 - tx) : tx;
            int sty = p.vf ? (th - 1 - ty) : ty;
            const uint8_t* tile = def.tiles + (p.tile + sty*tw + stx) * 32;

            for (int y = 0; y < 8; y++)
                for (int x = 0; x < 8; x++) {
                    int sx = p.hf ? (7-x) : x;   // tile 内部像素镜像
                    int sy = p.vf ? (7-y) : y;
                    uint8_t b = tile[sy*4 + sx/2];
                    int v = (sx & 1) ? (b >> 4) : (b & 0xF);
                    if (v == 0) continue;
                    int X = p.x - x0 + tx*8 + x;
                    int Y = p.y - y0 + ty*8 + y;
                    if ((unsigned)X < (unsigned)img.w && (unsigned)Y < (unsigned)img.h)
                        img.set(X, Y, pal.colors[v]);
                }
        }
    }
    return img;
}
```

### ⚠ 翻转必须作用于整个 OBJ（最容易写错的地方）

GBA 的 OAM `hflip` / `vflip` 是**翻转整个 OBJ**，不是只翻转每个 8×8 tile 的内部。

一个 16×16 片段由 4 个 tile 排成 2×2 网格。设置 `hflip` 时：

```
✅ 正确：左列 tile ↔ 右列 tile 交换，同时每个 tile 内部像素左右镜像
❌ 错误：只做 tile 内部像素镜像，tile 顺序不变
```

**表现**：面向右的角色会头部和身体错位、碎片化。

游戏里**所有面向右的帧都是靠 `hflip` 实现的**（tile 数据和左向帧完全相同），
所以这个 bug 会命中所有右向动画。

验证用例：角色动画库帧 414（`oamStart=993`，6 个片段全部 `hf=1`）
—— 修正前是碎片，修正后是完整的右向角色。

---

**注意包围盒是每帧各自计算的**，所以不同帧的画布大小可能不同。
如果要播放动画，应当**用固定锚点对齐**（见 §6.3）。

---

## 三、三个主要数据区（中文版）

### 3.1 立绘 `0x082B3AE0`

```
动画 184    帧 184    OAM 1037   图块 11586   调色板 52   指令 184
动画表   0x082B3AE4
帧表     0x082B3DC8
OAM 池   0x082B494C
图块池   0x082B69B8
调色板池 0x083111FC
指令池   0x08311884
总大小   385,156 字节
```

**立绘的规律**：第 `i` 个动画 = 第 `i` 张立绘，只有 1 帧，`time = 0`。
所以"显示立绘 i"就是 `renderFrame(def, i)`。

尺寸不固定（48×72 ~ 192×216），每张由片段拼成。

`````
例：帧[0] = [6,0, 54,0, 1,0, 0,0]
      6 个 OAM 片段，从 OAM 池 0 开始
      54 个图块，从图块池 0 开始
      1 个调色板，从调色板池 0 开始
`````

### 3.2 物品图标 `0x083ED9FC`

```
动画 493    帧 500    OAM 101    图块 1624    调色板 342   指令 532
动画表   0x083EDA00
帧表     0x083EE1B8
OAM 池   0x083F00FC
图块池   0x083F0428
调色板池 0x083FCF2C
指令池   0x083FF9F4
总大小   75,848 字节
```

**第 `i` 个动画 = 第 `i` 个物品图标**，只有 1 帧，`time = 0`。
尺寸基本都是 16×16。

### 3.3 角色动画 `0x08311B84`

```
动画 2551   帧 3009   OAM 4795   图块 24398   调色板 162   指令 3990
动画表   0x08311B88
帧表     0x08314368
OAM 池   0x0831FF7C
图块池   0x08329558
调色板池 0x083E7F1C
指令池   0x083E9364
总大小   898,616 字节
```

**这是所有角色、所有动作的动画库。**

角色精灵由 6 个片段拼成 24×40，每帧 14 个图块（448 字节）。

`````
例：帧[411] = [6, 985, 14, 4969, 1, 3, 0, 0]
      6 个 OAM 片段（头/身体/左手/右手/左脚/右脚）
      14 个图块
      1 个调色板，索引 3（不同角色用不同调色板）
`````

---

## 四、小组件（UI / 特效 / 道具 / 动物）

除上面三个大区，还有 51 个较小的精灵定义，都是同一种格式：

| 地址 | 动画 | 帧 | OAM | 图块 | 调色板 | 内容 |
|---|---:|---:|---:|---:|---:|---|
| `0x080E83AC` | 1 | 1 | 3 | 5 | 3 | 小黑块 |
| `0x082AD1F0` | 4 | 8 | 7 | 4 | 1 | 小花 |
| `0x083ED1BC` | 3 | 16 | 3 | 52 | 2 | 闪光特效 |
| `0x08479108` | 4 | 16 | 2 | 384 | 4 | 窗户/窗帘 |
| `0x08480BDC` | 3 | 9 | 1 | 36 | 1 | 棕色箱子 |
| `0x084A3678` | 11 | 31 | 1 | 124 | 1 | 带框画 |
| `0x084A4910` | 8 | 8 | 1 | 32 | 1 | 书本 |
| `0x084A4E14` | 1 | 5 | 1 | 4 | 1 | 手指光标 |
| `0x084A4F3C` | 1 | 5 | 1 | 4 | 1 | 手指光标(变体) |
| `0x084A5068` | 27 | 102 | 1 | 768 | 46 | 立绘风格人物 |
| `0x084ABF08` | 6 | 6 | 20 | 109 | 2 | 深色块 |
| `0x084ACE34` | 1 | 1 | 9 | 48 | 1 | **月亮** |
| `0x084AD4D0` | 3 | 21 | 68 | 22 | 1 | 小物件 |
| `0x084ADBDC` | 1 | 1 | 36 | 49 | 1 | 数字 "1" |
| `0x084AE370` | 7 | 21 | 32 | 107 | 1 | **鸡（行走）** |
| `0x084AE488` | 1 | 3 | 3 | 4 | 1 | 文字"预览" |
| `0x084AF4E4` | 1 | 3 | 1 | 3 | 1 | 光标 |
| `0x084AF5C8` | 1 | 3 | 9 | 330 | 1 | 瀑布/水幕 |
| `0x084B1FCC` | 1 | 1 | 3 | 56 | 1 | 影子 |
| `0x084B3FAC` | 27 | 27 | 6 | 106 | 1 | 鸡头特写 |
| `0x084B4FE0` | 4 | 4 | 1 | 16 | 1 | 鸡（白底） |
| `0x084B7CA8` | 20 | 20 | 13 | 794 | 3 | **蛋** |
| `0x084BE2AC` | 3 | 3 | 2 | 72 | 1 | 数字 "1" |
| `0x084C0850` | 1 | 1 | 3 | 56 | 1 | 绿色图标 |
| `0x084C0FBC` | 2 | 2 | 1 | 8 | 1 | 棕色蛋 |
| `0x084C1130` | 1 | 1 | 9 | 110 | 1 | 鸡 |
| `0x084C2E1C` | 1 | 2 | 2 | 12 | 1 | 两张脸 |
| `0x084C3014` | 1 | 1 | 2 | 4 | 1 | 箭头 |
| `0x084C30F8` | 4 | 4 | 1 | 16 | 1 | 箭头(变体) |
| `0x084C339C` | 3 | 6 | 1 | 24 | 1 | 木板 |
| `0x084C3764` | 1 | 1 | 1 | 4 | 1 | V 字手势 |
| `0x084C3840` | 1 | 1 | 3 | 56 | 1 | "VS" |
| `0x084C3FAC` | 1 | 1 | 3 | 56 | 1 | 白手套 |
| `0x084C4718` | 1 | 1 | 3 | 56 | 1 | 罐子 |
| `0x084C4E84` | 3 | 10 | 11 | 41 | 2 | 电池 |
| `0x084C630C` | 1 | 4 | 4 | 16 | 1 | 红色形状 |
| `0x084C65BC` | 1 | 3 | 2 | 6 | 1 | 瓶子 |
| `0x084C6708` | 2 | 1 | 2 | 24 | 1 | 骰子 |
| `0x084C6A70` | 1 | 1 | 1 | 4 | 1 | 箭头 |
| `0x084C6B4C` | 1 | 3 | 18 | 120 | 1 | 蓝兜帽人脸 |
| `0x084D4CC4` | 1 | 3 | 3 | 4 | 1 | 青色进度条 |
| `0x084D5354` | 1 | 1 | 1 | 4 | 1 | 浅绿方块 |
| `0x084D5868` | 22 | 22 | 3 | 92 | 3 | 罐子(动画) |
| `0x084D668C` | 4 | 4 | 10 | 36 | 1 | 红色雪花 |

其余 7 个（`0x084D94D8` 起）解析为空，可能是占位。

**这一组里对编辑器最有用的是**：`0x084ACE34` 月亮、`0x084AE370` 鸡、`0x084B7CA8` 蛋、`0x084C3840` "VS"、`0x084AE488` "预览"。

---

## 五、播放动画

```c
void playAnim(SpriteDef& def, int animIndex) {
    Anim a = def.anims[animIndex];
    for (int i = 0; i < a.len; i++) {
        Ins ins = def.insPool[a.start + i];
        Image img = renderFrame(def, ins.frame);
        display(img, ins.time);      // 持续 ins.time 个时间单位
    }
}
```

`time` 的单位由游戏内部的 "timePerTick" 决定。经验值：**1 个 time ≈ 4-8 毫秒**。
编辑器里给个可调的速度倍率比较稳妥。

---

## 六、性能和内存（重要）

### 6.1 数据量

```
立绘      385 KB  ROM 数据，184 张
物品图标   76 KB  ROM 数据，493 个
角色动画  899 KB  ROM 数据，3009 帧
小组件    ~120 KB，51 个定义
────────────────────────────────
总计      ~1.4 MB
```

看起来不大，但**如果全部解码成 RGBA 纹理**：

```
立绘       184 × 120×160 × 4B  ≈ 14 MB
物品图标   500 ×  16×16  × 4B  ≈ 0.5 MB
角色动画  3009 ×  24×40  × 4B  ≈ 11.5 MB
────────────────────────────────
全部缓存    ≈ 26 MB 显存
```

**26 MB 对编辑器来说太重了**（还要算上地图图层、UI 等）。

### 6.2 必须遵守的规则

**① 绝对不要在启动时预解码任何精灵。**

```c
// ❌ 错误：启动时把所有立绘解码了
for (int i = 0; i < 184; i++) cache[i] = renderFrame(portraitDef, i);

// ✅ 正确：只解析头部（几百字节），需要时再解码
portraitDef = parseDefHeader(0x082B3AE0);   // 读 7 个 count + 计算偏移
```

**② 帧纹理用 LRU 缓存，限制总显存。**

```c
// 建议上限：32 MB 或 512 张纹理，先到先淘汰
struct FrameCache {
    unordered_map<Key, Texture> map;   // Key = (bankId, frameIndex)
    deque<Key> lruOrder;
    size_t totalBytes = 0;
    size_t limitBytes = 32 * 1024 * 1024;
};
```

**③ 解码是"按帧"的，不是"按图块池"的。**

```c
// ❌ 错误：把 24398 个图块全解码/上传
// ✅ 正确：渲染一帧只需要 14 个图块 = 448 字节
const uint8_t* tile = tilePool + (f.tileStart + k) * 32;
```

**④ 图块池和调色板池不要整块读进内存。**

```c
// ❌ 错误
uint8_t* allTiles = new uint8_t[24398 * 32];   // 780 KB

// ✅ 正确：直接按偏移读 ROM（或 mmap）
const uint8_t* tile = romBase + (0x08329558 - 0x08000000) + idx*32;
```

**⑤ 动画播放只缓存当前正在播的几帧。**

```c
// 一个动画最多 6 帧，缓存 6 张 24×40 纹理 = 23 KB
// 切换动画时释放旧的
```

**⑥ 立绘按需加载 + 立绘浏览器用缩略图。**

```
立绘浏览器：一次只显示可视区域的 20-30 张缩略图
缩略图尺寸：宽度 64px（原图 1/2 或 1/3）
滚动时淘汰滚出视野的
```

**⑦ 不要在渲染循环里解码。**

```c
// ❌ 每帧都重新解码 → 卡死
void onDraw() { Image img = renderFrame(def, frame); draw(img); }

// ✅ 帧号变了才解码，其余时间用缓存
if (frame != lastFrame) { img = cache.getOrDecode(def, frame); lastFrame = frame; }
draw(img);
```

### 6.3 固定锚点渲染（动画对齐）

**每帧的包围盒不同**，直接居中会导致角色上下乱跳。

```c
// ✅ 用固定画布 + 固定原点
const int CANVAS_W = 48, CANVAS_H = 64;
const int ORIGIN_X = 24, ORIGIN_Y = 40;   // OAM 坐标 (0,0) 落在这里

Image renderFrameFixed(SpriteDef& def, int frameIndex) {
    Image img(CANVAS_W, CANVAS_H);
    for (each piece p) {
        int X = p.x + ORIGIN_X + tx*8 + x;
        int Y = p.y + ORIGIN_Y + ty*8 + y;
        ...
    }
}
```

角色 24×40 用 48×64 的画布足够；立绘尺寸大，用各自的包围盒即可（单张显示不需要对齐）。

### 6.4 内存建议上限

| 项 | 建议上限 |
|---|---|
| 帧纹理缓存 | 32 MB |
| 同时缓存的帧数 | ≤ 512 |
| 立绘浏览器缩略图 | ≤ 64 张 |
| 动画播放缓存 | 每个动画 ≤ 8 帧 |
| 地图图层纹理 | 已有实现，别和精灵抢 |

---

## 七、美版对应地址

两个 ROM 的精灵定义表**顺序和参数完全一致**，可以直接按序号对应：

| 序号 | 中文版 | 美版 | 内容 |
|---:|---|---|---|
| 3 | `0x082B3AE0` | `0x0852D984` | 立绘 |
| 5 | `0x083ED9FC` | `0x086678A0` | 物品图标 |
| — | `0x08311B84` | `0x0856xxxx` | 角色动画（需另行定位） |

其余 51 个小组件同理，按扫描顺序一一对应。

---

## 八、验证用例

### 8.1 立绘 26

```c
Image img = renderFrame(portraitDef, 26);
// 期望：192×216（放大 3 倍后），金发角色半身像
```

### 8.2 物品图标 0（钻石）

```c
Image img = renderFrame(itemDef, 0);
// 期望：16×16，蓝色菱形钻石
```

### 8.3 角色动画 74（用锤子砸石头被弹回）

```c
Anim a = charDef.anims[74];   // len=4
// 帧序列：87, 88, 90, 89，每帧 time=12
// 期望：玩家（蓝帽金发）抡锤子 → 被弹回
```

### 8.4 角色动画 70（喝饮料）

```c
Anim a = charDef.anims[70];   // len=6
// 帧序列：84, 85, 86, 85, 86, 84，每帧 time=12
// 期望：玩家举起手喝东西
// 注意：饮料本身是**另一个精灵**叠加渲染的，不在这 6 帧里
```

### 8.5 帧 411 的精确参数

```
帧[411] = [oamLen=6, oamStart=985, tileLen=14, tileStart=4969, colLen=1, colStart=3]
图块起始地址 = 0x08329558 + 4969*32 = 0x08350278
调色板地址   = 0x083E7F1C + 3*32    = 0x083E7F7C
```

---

## 九、实现顺序建议

1. **解析定义头**（读 7 个 count + 算 7 个池偏移）—— 50 行
2. **渲染单帧**（§2 的算法）—— 80 行
3. **接进立绘浏览器**（184 张，先只显示一屏）—— 验证正确性
4. **帧缓存 LRU** —— 加性能保护
5. **动画播放器**（按 insPool 播放）—— 加时间控制
6. **接进事件预览**（立绘 + 说话者 + 文本）
7. **接进 NPC 列表**（每个角色的行走图缩略）

**每完成一步都对照 §8 的验证用例。**
---

## 十、角色日程（ActorSchedule）

> 已完成静态解析。共 **10 组**日程，每组含一个函数指针 + 一个日程指针数组。
> 完整导出见 `analysis/schedules.txt`（484 行）。

### 10.1 数据结构

```c
// 组头（ActorScheduleHeader）
struct ScheduleHeader {
    u32 fnPtr;        // int(*)(GameData*) —— 决定当前用哪个变体
    u32 unknown;      // 恒为小整数
    u32 scheduleArray;// -> u32[] 日程指针数组，以 0 结尾
};

// 单个日程（ActorSchedule）
struct Schedule {
    u32 count;        // 条目数
    u32 entries;      // -> ScheduleEntry[]
};

// 日程条目（ScheduleEntry，8 字节）
struct ScheduleEntry {
    u16 time;         // 从早上 6:00 起的分钟数
    u16 pad;          // 恒为 0
    u32 scriptHeader; // -> ScriptHeader
};

// 脚本头（ScriptHeader）
struct ScriptHeader {
    u32 points;       // -> ScriptPoint[]
    u16 pointCount;
    u16 x;            // 初始 X
    u16 y;            // 初始 Y
    u8  flagsA;       // 见 §10.5
    u8  flagsB;
};

// 路径点（ScriptPoint，4 字节）
struct ScriptPoint {
    u16 time;         // 到达该点的相对时间
    u16 coord;        // 坐标值
    u8  isY;          // 非 0 = 这是 Y 坐标，否则是 X 坐标
    u8  pad[1];
};
```

### 10.2 时间换算

```c
// time 是从 06:00 起的分钟数
int totalMinutes = entry.time + 6*60;
int hour = (totalMinutes / 60) % 24;
int minute = totalMinutes % 60;

// 例：time=0 -> 06:00，time=60 -> 07:00，time=1054 -> 23:34
```

### 10.3 已定位的 10 组

| 组 | 组头地址 | fn 指针 | 数组地址 | 变体数 |
|---:|---|---|---|---:|
| 0 | `0x080F12DC` | `0x0803D699` | `0x080F12E8` | 5 |
| 1 | `0x080F181C` | `0x0803D6F1` | `0x080F1828` | 22 |
| 2 | `0x080F2068` | `0x0803D8D9` | `0x080F2074` | 4 |
| 3 | `0x080F221C` | `0x0803D929` | `0x080F2228` | 6 |
| 4 | `0x080F2354` | `0x0803DA5D` | `0x080F2360` | 6 |
| 5 | `0x080F261C` | `0x0803DB41` | `0x080F2628` | 3 |
| 6 | `0x080F286C` | `0x0803DB6D` | `0x080F2878` | 5 |
| 7 | `0x080F2C14` | `0x0803DBC5` | `0x080F2C20` | 3 |
| 8 | `0x080F2C64` | `0x0803DC09` | `0x080F2C70` | 5 |
| 9 | `0x080F2E40` | `0x0803DC5D` | `0x080F2E4C` | 23 |

**数组的第 0 项通常是 `null`**，实际变体从索引 1 开始。

### 10.4 解析代码

```c
vector<ScheduleHeader> parseAllSchedules() {
    vector<ScheduleHeader> out;
    for (u32 a = 0x080F0000; a < 0x080F3400; a += 4) {
        u32 fn  = readU32(a + 0);
        u32 arr = readU32(a + 8);
        if (fn < 0x08000000 || fn > 0x080D0000) continue;   // 必须是代码指针
        if (arr < 0x080F1200 || arr > 0x080F4000) continue; // 必须在本区

        // 数一下数组长度（允许中间有 null）
        int n = 0, real = 0;
        while (n < 32) {
            u32 v = readU32(arr + n*4);
            if (v == 0) { n++; continue; }
            if (!isValidSchedule(v)) break;
            real++; n++;
        }
        if (real >= 1) out.push_back({ fn, arr, n });
    }
    return out;
}

bool isValidSchedule(u32 s) {
    if (s < 0x080F1200 || s > 0x080F4000) return false;
    u32 cnt = readU32(s), ep = readU32(s + 4);
    return cnt >= 1 && cnt <= 64
        && ep >= 0x080F1300 && ep <= 0x080F3400;
}
```

### 10.5 flagsA / flagsB 的含义（部分已知）

`ScriptHeader+0x0A`（flagsA）观察到的值：

| 值 | 推测 |
|---:|---|
| `0x05` | 走路去（跨地图） |
| `0x06` | 走路去（同地图） |
| `0x07` | 站在某处 |
| `0x0A` | 消失/进入建筑 |
| `0x0B` | 在室内（回家/睡觉） |
| `0x15` | 特殊（可能带条件） |
| `0x26` | 特殊 |

`ScriptHeader+0x0B`（flagsB）：`0x00` / `0x04` / `0x10` 三种，
`0x10` 出现在「起床」和「回家」的条目上。

**这一块还没有完全逆向，编辑器先按原值显示即可**（用十六进制标注）。

### 10.6 组 → NPC 的映射

**尚未完全确定。** 已知：

- 每组头有一个独立的函数指针（`0x0803D699` ~ `0x0803DC5D`），可能是「取当前变体索引」的函数
- 文档说 `[ScheduledActor+0x3C]` 是索引
- 43 个 NPC 只对应 10 组 → 多个 NPC 共用一组，靠索引区分变体

**编辑器可以先做成「按组浏览」**，不急着绑定到具体 NPC。

### 10.7 编辑器 UI 建议

**① 时间轴视图（推荐）**

```
组 0 / 变体 1

06:00  ●━━ 起床 (520,352)
07:00  ●    (520,352)
07:31  ●━━ 移动到 (104,704)
08:19  ●    (776,184)
10:02  ●    (776,184)
10:51  ●━━ (104,0)
11:21  ●━━ 消失 (64,83)
13:03  ●━━ (572,227)
       ⋮
23:34  ●━━ 回家 (72,80)
```

**② 地图叠加（更有用）**

```
把某个变体的所有 (x, y) 点画在地图上，
用连线表示移动路径，每个点标注时间。
```

这样可以一眼看出 NPC 一天的移动路线。

**③ 变体切换器**

```
[变体 1] [变体 2] [变体 3] [变体 4] [变体 5]
```

每个变体一张地图叠加图或一条时间轴。

### 10.8 性能

**schedule 数据极小**，可以全部预解析：

```
10 组 × 最多 23 个变体 × 最多 60 条 = 最多 ~14000 条
每条 8 字节 = 112 KB
完全可以直接全读进内存，不需要 LRU。
```

UI 上只要注意：
- 地图叠加时，**同一时刻只画一个变体**（不要 23 个变体全画）
- 时间轴控件用虚拟滚动（条目最多 60 条，其实不需要）

### 10.9 验证用例

```
组 0 / 变体 1 应该有 17 条，
第一条 time=0（06:00），位置 (520, 352)，script=0x080F1560，4 个路径点；
最后一条 time=1054（23:34），位置 (72, 80)，script=0x080F147C，0 个路径点。

组 0 / 变体 4 只有 1 条：
06:00 位置 (72, 80) —— 整天待在室内。
```

### 10.10 美版对应

美版的日程数据在 `0x080Fxxxx` 附近，结构与中文版相同，
可用同样的扫描算法定位（`fn` 是代码指针、`arr` 在数据区）。