# 精灵/行走图逆向 —— 已完成与待解决

## 一、已确认的精灵系统结构（来自 ref/FOMT-DOC-master/Sprites.txt）

```
整份精灵定义（构造函数的参数）:
  对 7 种数组各重复一次:
    u16 count
    (2 字节对齐填充)
    count 项数据

7 种数组依次是:
  1. 动画表        4 字节/条  {u16 len, u16 start}
  2. 帧元数据     16 字节/条  {oamLen,oamStart, tileLen,tileStart,
                              colLen,colStart, affLen,affStart}
  3. OAM 池        8 字节/条  {attr0, attr1, attr2, 0}
  4. 图块池       32 字节/条  4bpp 8×8
  5. 调色板池     32 字节/条  16 色 × u16
  6. 旋转缩放池    8 字节/条
  7. 动画指令池    4 字节/条  {u16 frame, u16 time}
```

渲染规则:
```
某帧的每个 OAM 条目:
  实际 tile  = 帧的 tileStart + (oam.attr2 & 0x3FF)
  实际调色板 = 帧的 colStart  + ((oam.attr2 >> 12) & 0xF)
  屏幕位置   = oam.attr1 低 9 位(有符号), oam.attr0 低 8 位(有符号)
```

## 二、两个 ROM 的精灵定义表完全对应

扫描结果：**中文版和日版各 54 个定义，顺序和参数一一对应**。

| # | 中文版 | 美版 | 动画 | 帧 | OAM | tile | pal | 内容 |
|---:|---|---|---:|---:|---:|---:|---:|---|
| 3 | `0x082B3AE0` | `0x0852D984` | 184 | 184 | 1037 | 11586 | 52 | **立绘** |
| 5 | `0x083ED9FC` | `0x086678A0` | 493 | 500 | 101 | 1624 | 342 | **物品图标** |
| — | `0x0847xxxx`-`0x084Exxxx` | | | | | | | UI/特效/动物 |

渲染验证：立绘、钻石、心、蛋、锤子、金币、鸡、月亮、"VS"、"预览" 等全部正确。

## 三、角色行走图的机制（已确认部分）

```
每帧 = 448 字节 = 14 个 tile，在 ROM 里连续存放
游戏每帧把这一块 DMA 到 OBJ VRAM 的固定槽位（玩家是 tile 64）
DMA 队列条目 16 字节: {src, dst, control, 0}
  例: {0x08350278, 0x06010800, 0x84000070, 0}
      0x84000070 的低 16 位 = 0x70 = 112 字 = 448 字节
```

## 四、已捕获的玩家帧

| ROM 地址 | tile 偏移 | 朝向 |
|---|---:|---|
| `0x08350278` | 19 | 右下 |
| `0x083592B8` | 1173 | 正面 |
| `0x083756B8` | 4789 | 背面 |

三者全部 ≡ 24 (mod 32)，说明来自同一图块池，基址约 `0x08350018`。

间隔不是 448 的倍数（1154 和 3616 个 tile），说明**每帧大小可变**，必须查表。

## 五、卡住的地方

**找不到「角色 → 动画 → 方向 → 帧」的映射表。**

已排除的假设：
- 帧地址不是 ROM 里的指针（搜 `0x08350278` 等 u32：0 处）
- 帧元数据里没有 `tileLen=14, tileStart=19/1173/4789` 的记录
- tile 偏移 19/1173/4789 不在任何 u16 表里成组出现
- EWRAM 里没有指向 `0x0835xxxx` 的指针（只有 DMA 队列那一条）

## 六、相关文档位置

- `ref/FOMT-DOC-master/Sprites.txt` —— 精灵系统结构（权威）
- `ref/FOMT-DOC-master/Entities.txt` —— 角色/实体结构
- `ref/FOMT-DOC-master/TileVramManager.txt` —— VRAM 分配器
- `ref/FOMT-DOC-master/tools/py/sprite-frame-dump.py` —— 官方 dump 工具（PNG 版）

## 七、可用的工具

- `analysis/render_all54.py` —— 渲染 54 个定义的第一帧成联络表
- `analysis/render_sheet.py` —— 渲染某个定义的所有帧
- `analysis/PORTRAIT_DECODER_SPEC.md` —— 立绘解码规范（已完成，可交付编辑器）