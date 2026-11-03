# 立绘（Portrait）解码规范 —— 给编辑器

> 已验证：184 张立绘全部可解，与 `analysis/out/portraits/` 逐字节一致。
> 编辑器应像解地图一样自己从 ROM 解码，不依赖外部 PNG。

---

## 一、数据结构

主表在 `0x082B3AE0`，是 5 个子表的目录：

```
+0x00  u16 count0 = 184
+0x02  u16 ?
+0x04  block0  0x082B3AE4   4 字节 × 184     名字/索引
       u16 count1 = 184
       block1  0x082B3DC8   16 字节 × 184    ★ 立绘记录
       u16 count2 = 1037
       block2  0x082B494C   8 字节 × 1037     精灵表片段（拼图布局）
       u16 count3 = 11586
       block3  0x082B69B8   32 字节 × 11586   图块（4bpp）
       u16 count4 = 52
       block4  0x083111FC   32 字节 × 52      调色板（16 色 × u16）
```

### 立绘记录（16 字节，0x082B3DC8 + pid*16）

```
+0   u16  ?
+2   u16  精灵表条目索引   → 0x082B494C + idx*8
+4   u16  tile 个数
+6   u16  tile 起始索引   → 0x082B69B8 + idx*32
+8   u16  ?
+A   u16  调色板索引      → 0x083111FC + idx*32
```

### 精灵表片段（8 字节，0x082B494C + idx*8）

```
+0  u16  f1   dy(bit0-7 有符号) | A(bit14-15)
+2  u16  f2   dx(bit0-8 有符号9位) | B(bit14-15)
+4  u16  tile 偏移（相对该立绘的起始 tile）
+6  u16  结束标记（非 0 则停止）
```

**一段连续的片段组成一张立绘**，从记录的 `精灵表条目索引` 开始，
读到 `+6 != 0` 或超过 32 项或 tile 偏移不再递增为止。

---

## 二、片段尺寸解码

```c
struct Piece { int dx, dy, w, h, off; };

Piece decode(uint16_t f1, uint16_t f2, uint16_t off) {
    int A = f1 >> 14;
    int B = f2 >> 14;
    int w, h;
    if (A == 0) {
        w = h = 8 << B;
    } else {
        int p  = ((B + 1) >> 1) + 1;
        int r2 = 8 << p;
        int r0 = (B == 1) ? 8 : (r2 >> 1);
        if (A == 1) { h = r0; w = r2; }
        else        { h = r2; w = r0; }
    }
    int dx = f2 & 0x1FF;  if (dx >= 256) dx -= 512;   // 9 位有符号
    int dy = f1 & 0xFF;   if (dy >= 128) dy -= 256;   // 8 位有符号
    return { dx, dy, w, h, off };
}
```

尺寸只会是 8/16/32/64。不是这四个值之一 → 视为数据结束。

---

## 三、调色板

```c
// 0x083111FC + palIdx*32，16 个 u16
uint16_t c = readU16(base + i*2);
int r = c & 0x1F, g = (c >> 5) & 0x1F, b = (c >> 10) & 0x1F;
// 展开到 8 位（和地图调色板一样）
uint8_t R = (r << 3) | (r >> 2);
uint8_t G = (g << 3) | (g >> 2);
uint8_t B = (b << 3) | (b >> 2);
```

---

## 四、图块格式

**4bpp 线性，每 tile 32 字节**：

```c
// 8x8 像素，每行 4 字节，每字节两个像素（低半字节先）
for (int y = 0; y < 8; y++)
    for (int x = 0; x < 8; x++) {
        uint8_t b = tile[y*4 + x/2];
        int v = (x & 1) ? (b >> 4) : (b & 0xF);
        if (v == 0) continue;            // 0 = 透明
        pixel[x][y] = palette[v];
    }
```

---

## 五、渲染一张立绘

```c
Image renderPortrait(int pid) {
    Record r = readRecord(pid);            // 0x082B3DC8 + pid*16
    vector<Piece> pieces = readList(r.listEnt);
    if (pieces.empty()) return {};

    // 1. 求包围盒
    int x0 = min over pieces of p.dx;
    int y0 = min over pieces of p.dy;
    int W  = max(p.dx + p.w) - x0;
    int H  = max(p.dy + p.h) - y0;

    // 2. 调色板
    Palette P = readPalette(r.pal);

    // 3. 逐片段贴图
    int addr = TILES + r.tile0*32;
    for (Piece p : pieces) {
        int tw = p.w / 8, th = p.h / 8;
        for (int t = 0; t < tw*th; t++) {
            int tx = t % tw, ty = t / tw;
            uint8_t* tile = ROM + addr + (p.off + t)*32;
            for (int y = 0; y < 8; y++)
                for (int x = 0; x < 8; x++) {
                    int v = nibble(tile, x, y);
                    if (!v) continue;
                    int X = p.dx - x0 + tx*8 + x;
                    int Y = p.dy - y0 + ty*8 + y;
                    if (inBounds) image[X][Y] = P[v];
                }
        }
    }
    return image;
}
```

背景用绿色 `(0,255,0)` 填充（原工具的惯例，方便看到透明区）。

---

## 六、验证

```
184 张全部可解，尺寸从 48×72 到 192×216 不等（缩放 3 倍后输出）。
和 analysis/out/portraits/portrait_000..183.png 逐字节一致。
```

前几个的尺寸：

| id | w×h | tile 数 | 调色板 |
|---:|---|---:|---:|
| 0 | 48×72 | 54 | 0 |
| 1 | 64×72 | 62 | 0 |
| 2 | 72×72 | 69 | 0 |

---

## 七、编辑器集成

### 7.1 事件预览里显示立绘

事件脚本里的三连：

```
call 0x02C speaker(actorId)      ; 说话者
call 0x02F portrait(portraitId)  ; 立绘
call 0x021 talkDisplay(strIdx)   ; 文本
```

渲染成：

```
┌──────────┬─────────────────────────────┐
│          │ 凯伊                        │
│  [立绘]  │ 啊、海之家后天就开了。      │
│  153     │ 有空就过来吧、              │
└──────────┴─────────────────────────────┘
```

### 7.2 立绘浏览器

独立的标签页，网格显示 184 张，带 id 和尺寸。

### 7.3 缓存

立绘解码一次约几百微秒，但建议缓存成纹理（184 张 × 平均 100×150 ≈ 10 MB）。

---

## 八、注意事项

- **tile 数据是 4bpp 线性**，不是地图那种 8bpp
- **像素值 0 = 透明**
- 片段可以有负的 dx/dy（超出包围盒的部分被裁掉）
- tile 偏移必须严格递增，否则视为数据结束（防止越界）
- 立绘尺寸不是固定的，每张都可能不同
- 调色板只有 52 组，多张立绘共用
- 主表里 block2 的 1037 项是**立绘的拼图片段**，不是行走图