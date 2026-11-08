# fomt_cn — Harvest Moon: Mineral Town (CN) reconstruction

Baseline: [StanHash/fomt](https://github.com/StanHash/fomt) (US decompilation).
Target ROM: `HMCN.gba` (A4NJ base + CN patch, 8 MiB).

Goal of this tree: **reach Stan's coverage first**, then fill the CN-specific parts.

## Layout

```
fomt_cn/
  include/     headers copied from Stan (39 files)
  src/         C++/C sources from Stan (40 .cc -> .cpp, m4a.c, pure_virtual.c)
               plus src/crt0.s, src/m4a_1.s (hand-written asm in Stan too)
  asm/         2901 functions disassembled from HMCN.gba, grouped by Stan's
               asm file (main.s, interrupt.s, code_entities.s, ...)
  data/        (to be generated: data.s / start.s / event.s / font / unknown)
  MAPPING.csv  our_addr, stan_addr, name, file, mode, size
```

## Naming / address convention

- `func_*` / `sub_*` 标签里的数字**是本项目（HMCN）的实际地址**，不是参考工程的地址
  （2026-11 全量重命名，2,646 个符号；此前用的是 Stan 地址）。
  按地址查符号请用 `arm-none-eabi-nm -n hmcn.elf`，名字与地址一致（仅 C++ 类名有残留）。
- 汇编里的 `@ 0xXXXXXXXX` 注释记录的是**参考工程（Stan 美版）的地址**，
  用它可以直接对照 Stan 的仓库。示例：

  ```
      thumb_func_start func_0801FDF4
  func_0801FDF4: @ 0x08020060        <- 标签=本项目地址, 注释=Stan 地址
  ```

- 语义命名的标签（`AgbMain` 等）两者共用，不做数字替换。
- 分支目标已转换为标签（`bl AgbMain`, `b .L080001C6`）。

## Address mapping

The code is almost identical to Stan's US build, but **not at a constant offset**:
function sizes differ slightly, so the delta drifts.

Known deltas (our address minus Stan address):

| region | delta |
|---|---|
| 0x0800018C (AgbMain) | 0 |
| 0x08020060 | -0x26C |
| 0x0803A8A4 | -0x26C |
| 0x0809E804 | ~-0x5C8 |
| 0x080D102C (Unpack) | -0x848 |
| 0x080D3948 (memcmp) | -0x848 |

`MAPPING.csv` has the per-function result (2404 matched / 497 unmatched).

## IMPORTANT: data offsets

- Literal pools in `asm/` are **our** values (correct for HMCN.gba).
- `src/*.cpp` are symbolic; they do not hardcode data addresses.
- Stan's `asm/data/*.s` and `src/sound_data.s` are **not copied**: they `.incbin`
  from `baserom.gba` with US offsets. Our data layer will be generated separately
  with our own offsets.

## Progress

| file | range | status |
|---|---|---|
| `src/sram_proxy.cpp` | 0x080002E0-0x080004C2 | C++ |
| `src/sram_proxy_2.cpp` | 0x0800063C-0x080007E6 | C++ |
| `src/interrupt.cpp` | 0x080004C4-0x08000580 | C++ |
| `asm/heap_runtime.s` | 0x08000584-0x0800063A | asm (libagbc++ new/delete thunks) |

Replaced originals are kept in `asm/_replaced/`.
The C++ files also provide `func_080xxxxx` / `sub_080xxxxx` aliases so the rest
of the assembly tree still resolves.

## Known issues

1. Function boundaries are heuristic (prologue + BL targets + Stan matching).
   A few false-positive/tiny functions and some merged functions remain,
   especially near the end of the code region (0x0E0000+).
2. `src/` and `asm/` overlap: we cannot map Stan's `src/*.cc` functions to
   addresses without building Stan's ROM (needs agbcc + US baserom).
   So `src/` is the C++ baseline, `asm/` is the address-complete picture.
3. No build system yet (Makefile/lds) — needs toolchain + baserom decision.
4. CN-specific code changes are among the 497 unmatched functions; not yet
   separated from detection noise.

## Next steps

- Generate `data/` (data.s with `.incbin`, event.s, start.s, unknown blocks).
- Confirm the CN font format (12x12? column-major?) via the text renderer.
- Split the 497 unmatched functions into "CN patch" vs "detection noise".

## 构建依赖（硬性）

```
rom/HMCN_original.gba
  SHA1  12671948b0aafa155237973fc709fc21348c07c7
  8388608 字节
```

**这是构建的硬依赖，不是可选项。**

- `assets/*.s` 里有 **4247 处 `.incbin "rom/HMCN_original.gba"`**，直接从该文件挖原始字节
- `rom/` 已被 `.gitignore` 忽略 —— 每个新克隆必须自行放置该文件
- `make` 前会自动跑 `check-rom`，文件缺失或 SHA1 不符会**立即中止**，不会产出一个错误的 ROM

```bash
$ make
ROM OK: rom/HMCN_original.gba
...
$ make compare
hmcn.gba: OK
```

**`../../HMCN.gba`（仓库外的打补丁工作副本）不参与构建。**

---

## CI 规则（写死，不许绕过）

### 规则 1：第一层构建守卫失败 → 修源码

```
不许改账本绕过。
不许改 check-rom 的 SHA1 常量来「让它过」。
不许把 .incbin 指回打补丁的 ROM。
```

### 规则 2：第二层 hm verify 失败 → 查 ROM 或锚点

```
先查：ROM 是否被换（SHA1 变了？）
     锚点地址是否漂移（函数搬家了？）
不许：删锚点、删条目、把 confidence 改成 guess 来绕过。
```

### 规则 3：第二层 build_evidence 自洽失败 → 修构建

```
先查：构建是否真的 byte-exact（cmp 是否为 0）
不许：改 progress.json 里的 build_evidence 字符串来「对齐」实际输出。
      账本要描述的必须是真实构建状态，不是反过来。
```

<!-- commit test 1793683892 -->

---

## 教训：`|| false` 会吞掉编译错误

```makefile
# 反例
$(BUILD)/src/%.o: $(ROM_DIR)/src/%.cc
	@$(CPP) $< | ($(CC1PLUS) ... -o $(BUILD)/src/$*.s || false)   # ← 错误被吞
```

`|| false` 让这一行永远返回 0，**make 的退出码变成 0**，即使编译器报了 `error:`。

后果：CI 层1 只看 `make` 退出码会漏掉编译错误，构建「成功」但产物是陈旧/残缺的 `.s` 拼出来的。

**加 `|| false` 前必须回答：失败时谁负责让构建失败？**

当前状态：

| 规则 | 有 `|| false` | 兜底方式 |
|---|---|---|
| 通用 `.cc` 规则 | ❌ 已移除 | 编译器错误直接让 make 失败 |
| `field.o` 混编 | ✅ 保留 | 后续 `splice_cn_blobs.py` + `as` 组装，`.incbin` 兜底 |
| `barn.o` 混编 | ✅ 保留 | 同上 |

**但即使保留了 `|| false`，CI 层1 也不依赖 make 退出码** —— 它扫描构建日志里
「`文件:行:列: error:`」格式的行（白名单），裸 `error:` 不触发，避免误报。
