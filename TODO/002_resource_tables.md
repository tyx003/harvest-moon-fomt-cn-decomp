# 任务 002：逆向「资源表 / 描述符」为 C++ 源码

**状态**：待办　**优先级**：高　**预估**：1-2 天

## 目标

把立绘系统依赖的三块基础设施反编译成 C++，使 `make compare` 保持一致。

| 地址 | 名字 | 大小 | 说明 |
|---|---|---:|---|
| `0x0805E410` | `ResTableInit` | 149 B | 解析资源主表，写虚表 `0x080E6DF8` |
| `0x0805E4A5` | `ResTableGet4` | 47 B | block0 访问器（步长 4） |
| `0x0805E4D4` | `ResTableGet16` | 208 B | block1 访问器（步长 16） |
| `0x080AD6DC` | `PortraitBuildDesc` | 124 B | id → 32 字节描述符 |
| `0x080AD740` | `Copy32` | 24 B | 32 字节块拷贝 |
| `0x080AD758` | `PortraitCheckId` | 88 B | id 合法性校验 |
| `0x0805E6E0` | `OamBuildSprites` | 648 B | OAM 批量构建 |
| `0x0805E968` | `OamWriteEntry` | 120 B | 单条 OAM 写入 |

## 已知数据结构

### 资源主表 `0x082B3AE0`

```
+0      u16 count0=184     block0 0x082B3AE4  步长 4
        u16 count1=184     block1 0x082B3DC8  步长 16   ← 立绘记录
        u16 count2=1037    block2 0x082B494C  步长 8    ← 精灵表
        u16 count3=11586   block3 0x082B69B8  步长 32   ← 图块
        u16 count4=52      block4 0x083111FC  步长 32   ← 调色板
        u16 count5=0       block5 0x08311880  步长 8    （空）
        u16 count6=184     base   0x08311884  步长 4
```

解析后结构（`ResTableInit` 的输出）：

```cpp
struct ResTable {
    void* vtbl;      // +0x00 = 0x080E6DF8
    void* block0;    // +0x04
    void* block1;    // +0x08
    void* block2;    // +0x0C
    void* block3;    // +0x10
    void* block4;    // +0x14
    void* block5;    // +0x18
    void* base;      // +0x1C
    u16   count0;    // +0x20
    u16   count1;    // +0x22
    u16   count2;    // +0x24
    u16   count3;    // +0x26
    u16   count4;    // +0x28
    u16   count5;    // +0x2A
    u16   count6;    // +0x2C
};
```

### 立绘记录（block1，16 字节）

```cpp
struct PortraitRecord {
    u16 pieceCount;   // +0
    u16 spriteEntry;  // +2   → 0x082B494C + idx*8
    u16 tileCount;    // +4
    u16 tileStart;    // +6   → 0x082B69B8 + idx*32
    u16 flags;        // +8   （恒为 1）
    u16 palette;      // +A   → 0x083111FC + idx*32
    u32 reserved;     // +C   （恒为 0）
};
```

### 描述符（32 字节，运行时）

```cpp
struct SpriteDesc {
    const void* list;      // +0x00
    u32         count;     // +0x04
    const void* tileSrc;   // +0x08
    u16         tileLen;   // +0x0C
    const void* palSrc;    // +0x10
    u16         palLen;    // +0x14
    u32         unk18;     // +0x18
    u32         unk1C;     // +0x1C
};
```

## 虚表 `0x080E6DF8`

```
+0x0C → 0x0805E4A5   ResTableGet4
+0x10 → 0x0805E4D5   ResTableGet16
```

## 实施步骤

同任务 001，按「小到大」：
1. `Copy32`（24 B）
2. `ResTableGet4`（47 B）
3. `PortraitCheckId`（88 B）
4. `OamWriteEntry`（120 B）
5. `PortraitBuildDesc`（124 B）
6. `ResTableInit`（149 B）
7. `ResTableGet16`（208 B）
8. `OamBuildSprites`（648 B，最复杂）

## 验收标准

- [ ] `make compare` → `hmcn.gba: OK`
- [ ] 上述 8 个函数全部由 C++ 实现
- [ ] 新增的 `include/` 头文件描述 ResTable / PortraitRecord / SpriteDesc

## 参考资料

- `analysis/portraits/PORTRAIT_SYSTEM.txt` 第 A~F 节
