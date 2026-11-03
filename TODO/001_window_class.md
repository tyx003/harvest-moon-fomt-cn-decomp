# 任务 001：逆向「窗口 / 立绘」类为 C++ 源码

**状态**：待办　**优先级**：高　**预估**：3-5 天

## 目标

把 `0x0804F530 - 0x08050C60` 这段（44 个函数、5952 字节）从原始字节
还原成 `src/window.cc`，并使 `make compare` 仍然通过（字节级一致）。

这是整份 ROM 里唯一有 C++ 类结构、但反编译项目完全没碰的模块。

## 背景

反编译项目当前覆盖率 **16.6%**（157,696 / 948,800 字节），
覆盖的是游戏逻辑（Farm/Barn/Npc/Animal/ScriptEngine 等）。
图形/UI/窗口层全部未做，这段代码目前是 `.cn_fill_043` 里的原始字节。

## 已知信息（逆向已完成，可直接用）

### 类型结构

这是 C++ 句柄类：`this` 指向一个 4 字节的句柄，`[this]` 才是实现对象。

```cpp
class Window {
    Impl* impl;                      // +0
public:
    void SetSprite(int id) { impl->SetSprite(id); }  // 编译成 12 字节 thunk
};
```

### 实现对象布局

| 偏移 | 含义 |
|---|---|
| `+0x008` | 状态：0=关闭 2=挂起 3=打开 6=特殊 |
| `+0x00C` | 模式字节（Open 时设为 9） |
| `+0x158` | 可见标志 |
| `+0x1D8` | 图块槽位句柄（喂给 `0x08007D54` 求 VRAM 槽） |
| `+0x1E4` | 描述符 32 字节 `{list, count, tile_src, tile_len, pal_src, pal_len}` |
| `+0x1EC` | 调色板槽位句柄（喂给 `0x080074C8`） |
| `+0x494` | 子结构（`GetField494` 返回其地址） |
| `+0x550` | 6 位标志（`GetFlag6` / `SetFlag6`） |

对象总大小约 `0x200` 字节（部分字段超过，需实测确认）。

### 状态机

```
WindowOpen():     WindowReset(); state = 3; mode = 9;
WindowSuspend():  if (state) state = 2;
WindowResume():   if (state) state = 0;
WindowReset():    state 0 路径，释放资源（0x0804EE6C）
WindowDrawMain(): switch (impl->state) { case 0..6 }
```

### 外部依赖（已命名，可直接调用）

| 地址 | 名字 | 用途 |
|---|---|---|
| `0x0805E6E0` | `OamBuildSprites` | OAM 批量构建 |
| `0x08008F14` | `DmaBuild` | DMA 描述符构造 |
| `0x08009020` | `DmaExec` | DMA 执行 |
| `0x08007D54` | `TileSlotGet` | VRAM tile 槽位 |
| `0x080074C8` | `PalSlotGet` | 调色板槽位 |
| `0x080AD740` | `Copy32` | 32 字节块拷贝 |
| `0x080AD6DC` | `PortraitBuildDesc` | 描述符生成（见任务 002） |
| `0x0805E410` | `ResTableInit` | 资源主表解析（见任务 002） |
| `0x0805E634` | `SpriteAnimTick` | 动画计时 |

## 函数清单

| 地址 | 当前命名 | 字节 | 调用者 |
|---|---|---:|---:|
| `0x0804F530` | `WindowDrawMain` | 2974 | 1 |
| `0x080500CE` | `sub_080500CE` | 90 | 1 |
| `0x08050128` | `WindowReset` | 72 | 2 |
| `0x08050170` | `WindowOpen` | 24 | 3 |
| `0x08050188` | `WindowSuspend` | 20 | 1 |
| `0x0805019C` | `WindowResume` | 20 | 1 |
| `0x080501B0` | `WindowSetText` | 84 | 4 |
| `0x08050204` | `WindowLayoutText` | 492 | 1 |
| `0x080503F0` | `WindowMeasureText` | 364 | 1 |
| `0x0805055C` | `sub_0805055C` | 40 | 11 |
| `0x08050584` | `WindowBuildTextRuns` | 112 | 11 |
| `0x080505F4` | `sub_080505F4` | 624 | 1 |
| `0x08050864` | `WindowSetSprite` | 100 | 1 |
| `0x080508C8` | `WindowSetSpriteLite` | 20 | 2 |
| `0x080508DC` | `WindowApplySprite` | 200 | 1 |
| `0x080509A4` | `WindowSpriteStep1` | 20 | 2 |
| `0x080509B8` | `WindowSpriteStep2` | 56 | 1 |
| `0x080509F0` | `WindowSpriteStep3` | 12 | 2 |
| `0x080509FC` | `WindowClearText` | 80 | 0 |
| `0x08050A4C` | `WindowCreate` | 76 | 29 |
| `0x08050A98` | `sub_08050A98` | 40 | 43 |
| `0x08050AC0` | `sub_08050AC0` | 8 | 41 |
| `0x08050AC8` | `WindowDraw` | 32 | 47 |
| `0x08050AE8` | `WindowApiReset` | 12 | 32 |
| `0x08050AF4` | `WindowApiOpen` | 12 | 4 |
| `0x08050B00` | `WindowApiSuspend` | 12 | 26 |
| `0x08050B0C` | `WindowApiResume` | 12 | 1 |
| `0x08050B18` | `WindowApiSetText` | 20 | 109 |
| `0x08050B2C` | `sub_08050B2C` | 20 | 31 |
| `0x08050B40` | `sub_08050B40` | 20 | 3 |
| `0x08050B54` | `wrap_080501B0` | 16 | 73 |
| `0x08050B64` | `sub_08050B64` | 12 | 16 |
| `0x08050B70` | `sub_08050B70` | 12 | 13 |
| `0x08050B7C` | `WindowIsActive` | 28 | 40 |
| `0x08050B98` | `WindowApiLayoutText` | 36 | 30 |
| `0x08050BBC` | `WindowApiMeasureText` | 32 | 42 |
| `0x08050BDC` | `WindowApiSetSprite` | 12 | 163 |
| `0x08050BE8` | `WindowApiSetSpriteLite` | 12 | 29 |
| `0x08050BF4` | `WindowApiApplySprite` | 12 | 25 |
| `0x08050C00` | `WindowApiStep1` | 12 | 3 |
| `0x08050C0C` | `WindowApiStep2` | 12 | 1 |
| `0x08050C18` | `WindowApiStep3` | 12 | 2 |
| `0x08050C24` | `WindowGetFlag6` | 36 | 17 |
| `0x08050C48` | `WindowSetFlag6` | 40 | 10 |

## 实施步骤

### 1. 拆链接脚本

当前 `fomt_cn.lds` 里这段属于：

```
.cn_fill_043 0x0803F550 : { *(.cn_fill_043) }     // 覆盖 0x0803F550-0x0809AB3C (374252 B)
```

需要拆成：

```
.cn_fill_043a 0x0803F550 : { *(.cn_fill_043a) }    // 到 0x0804F530
.cn_obj_W1    0x0804F530 : { */src/window.o(.text) }
.cn_fill_043b 0x08050C60 : { *(.cn_fill_043b) }    // 到 0x0809AB3C
```

同时把 `build/cn_fill_043.o` 按 `0x0804F530 - 0x0803F550 = 65504` 字节切成两份。

### 2. 建立骨架

新建 `src/window.cc`，先声明类和所有方法，方法体全部留空
（用 `splice_cn_blobs.py` 的 profile 机制把未反编译的函数体填成 `.byte`）。

参考现有用法：

```python
# analysis/splice_cn_blobs.py
PROFILES = {
    'window': [
        ('WindowDrawMain',  0x000, 0x0B9E),   # 0x0804F530, 2974 字节
        ('WindowLayoutText', 0xB9E, 0x1EC),
        ...
    ],
}
```

并在 Makefile 增加对应规则（照抄 `field.o` / `barn.o` 的写法）。

### 3. 逐函数替换

按「小到大」的顺序反编译，每完成一个就把它的 blob 从 profile 里删掉：

1. 先做 12 字节的 thunk（`WindowApiReset` 等，16 个）——最简单
2. 再做 20-100 字节的小函数
3. 最后做 `WindowDrawMain`（2974 字节）和 `WindowLayoutText`（492 字节）

### 4. 每步验证

```bash
cd /d/Gba/recon/fomt_cn
export PATH=/c/msys64/usr/bin:/c/ARMGNU/bin:$PATH
rm -rf build && make -j8 && make compare
# 必须输出: hmcn.gba: OK
```

## 验收标准

- [ ] `make compare` 输出 `hmcn.gba: OK`
- [ ] `src/window.cc` 覆盖全部 44 个函数
- [ ] `splice_cn_blobs.py` 的 `window` profile 清空（不再有原始字节）
- [ ] `analysis/splice_cn_blobs.py` 的 window 条目删除

## 参考资料

- `analysis/portraits/PORTRAIT_SYSTEM.txt` —— 完整的立绘系统逆向笔记
- `analysis/portraits/FUNCTION_NAMES.txt` —— 函数命名表（含置信度）
- `analysis/codemap/functions.tsv` —— 全量代码地图
- `analysis/codemap/code.sym` —— 调试器符号（载入 mGBA 可对照）

## 风险

1. **边界可能有误**：`functions.tsv` 的切分基于 `bl` 目标，跳表里的 case 可能被误判。
   反编译时若发现 `make compare` 一直不通过，先怀疑边界。
2. **`WindowDrawMain` 里可能有跳表**（`mov pc, rN`），需要拆成 switch。
3. **内联函数**：thunk 很可能是编译期 inline 展开的，写 C++ 时要靠 `-O` 复现。
   GBA 用的是 gcc 2.9（`.gcc2_compiled.` 标记），注意编译选项要与现有代码一致。
