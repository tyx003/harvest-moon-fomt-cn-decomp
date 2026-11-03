# 窗口类反编译实操记录（第一条成功案例）

## 成果

0x08050BDC 已成功反编译成 C++，make compare 输出 hmcn.gba: OK。

```cpp
struct WindowImpl;
extern "C" void func_08050AD8(WindowImpl* self, int id);

struct Window {
    WindowImpl* impl;
    void SetSprite(int id);
};

void Window::SetSprite(int id) { func_08050AD8(impl, id); }
```

生成的机器码与 ROM 逐字节一致：

| 生成 | ROM |
|---|---|
| b500 push {lr} | b500 push {lr} |
| 6800 ldr r0,[r0] | 6800 ldr r0,[r0] |
| bl func_08050AD8 | bl 0x08050864 |
| bc01 pop {r0} | bc01 pop {r0} |
| 4700 bx r0 | 4700 bx r0 |

## 完整流程（下一个函数照这个做）

### 1. 在填充文件里找块边界

assets/cn_fill_043a.s / cn_fill_043b.s 里每个块长这样：

```asm
	.global func_08050AD8      @ 符号名与实际地址有偏移（历史遗留）
	.thumb_func
func_08050AD8:

	.incbin "HMCN.gba", 0x50864, 0x64
```

查 incbin 的 offset/size 是否是目标函数的精确范围。

### 2. 拆出这一块

- 把该 .global 块从填充文件里删掉
- 填充段被切成两半（这就是为什么已经有了 043a / 043b）
- 每拆一次，lds 里就要多一对 .cn_fill_* + 一条 .cn_obj_*

### 3. 改 fomt_cn.lds

```lds
.cn_fill_043a 0x0803F550 : { *(.cn_fill_043a) }
.cn_obj_W1    0x08050BDC : { */src/window.o(.text) }
.cn_fill_043b 0x08050BE8 : { *(.cn_fill_043b) }
```

### 4. 写 C++

- 新建 / 追加到 src/window.cc
- Makefile 的 EXTRA_OBJS 里要有 $(BUILD)/src/window.o
- 调用其它还没反编译的函数时，用它在填充段里的符号名（如 func_08050AD8）

### 5. 验证

```bash
cd /d/Gba/recon/fomt_cn
export PATH=/c/msys64/usr/bin:/c/ARMGNU/bin:$PATH
make -j8 && make compare     # 必须输出 hmcn.gba: OK
```

## 关键注意点

1. 填充段符号名有偏移：func_08050AD8 实际指向 0x08050864。
   这是资产生成器按「块结束地址」命名的历史遗留，不是 bug。
2. 每个函数的字节数必须精确：.cn_obj_W1 后面紧跟下一段填充，
   写多了/少了一个字节都会链接到错误地址。
3. 跨文件引用填充段符号必须用 extern "C"，否则会被 C++ 名字修饰。
4. Thumb 尾声：agbcc 用 -mthumb-interwork 时生成 pop {r0}; bx r0，
   而不是 pop {pc}，与本项目 flag 一致。

## 下一步

0x0804F530 WindowDrawMain（2974 B）是这一片里最大的，
建议先做 16 个 12 字节 thunk（0x08050AE8/0x80B00/...），
再做 20-100 字节的小函数，最后做 DrawMain。

thunk 写法：

```cpp
void Window::ApiReset() { func_08050128(impl); }
```

（对应 ROM：push {lr}; ldr r0,[r0]; bl 0x08050128; pop {r0}; bx r0）
---

## 进度

已反编译（截至本次）：

| 地址 | 函数 | 字节 | 状态 |
|---|---|---:|---|
| 0x08050AE8 | Window::ApiReset | 12 | OK |
| 0x08050AF4 | Window::ApiOpen | 12 | OK |
| 0x08050B00 | Window::ApiSuspend | 12 | OK |
| 0x08050B0C | Window::ApiResume | 12 | OK |
| 0x08050BDC | Window::SetSprite | 12 | OK |
| 0x08050BE8 | Window::ApiSetSpriteLite | 12 | OK |
| 0x08050BF4 | Window::ApiApplySprite | 12 | OK |
| 0x08050C00 | Window::ApiStep1 | 12 | OK |
| 0x08050C0C | Window::ApiStep2 | 12 | OK |
| 0x08050C18 | Window::ApiStep3 | 12 | OK |

合计 10 个函数 / 120 字节，全部 make compare 通过。

源文件：

```
src/window.cc    0x08050BDC
src/window_a.cc  0x08050AE8-0x08050B18 (4 个)
src/window_b.cc  0x08050BE8-0x08050C24 (5 个)
```

填充段现在被切成：

```
.cn_fill_043a1 0x0803F550-0x08050AE8
.cn_obj_WA     0x08050AE8  (window_a.o)
.cn_fill_043a2 0x08050B18-0x08050BDC
.cn_obj_W1     0x08050BDC  (window.o)
.cn_obj_WB     0x08050BE8  (window_b.o)
.cn_fill_043b  0x08050C24-0x0809AB3C
```

## 批量拆分脚本

analysis/split_thunks2.py —— 按区域提取填充块，自动生成新的 .s
用法：改 REGIONS 常量，重跑，然后同步 lds / Makefile

## 剩余

cluster A 还有 34 个函数（约 5.8 KB）：

```
0x0804F530 WindowDrawMain (2974 B)   <- 最大
0x080501B0-0x080505F4 (文本相关)
0x08050864-0x080509F0 (精灵相关)
0x08050A4C WindowCreate
0x08050AC8-0x08050BBC (带参数的包装)
```