# 代码审查包使用说明

这个目录是从开发工作区 `D:\Gba` 里挑出的**干净子集**，用于代码审查。
去掉了几百 MB 的中间产物（`analysis/out` 845 MB）、参考仓库（`ref` 719 MB）、
地图编辑器、模拟器等。

**整个目录 32.7 MB，967 个文件，可以直接编译并复现 ROM。**

---

## 目录结构

| 目录 | 大小 | 内容 |
|---|---:|---|
| `src/` | 1.4 MB | **反编译产物（主要审查对象）** |
| `asm/` | 0.3 MB | 仍是汇编的部分 |
| `include/` | 0.1 MB | 头文件 |
| `recon/` | 8.7 MB | 构建系统（Makefile / 链接脚本 / incbin 资产 / 原始 ROM）|
| `tools/` | 0.2 MB | 反编译辅助工具（36 个 Python 脚本）|
| `notes/` | 1.2 MB | **各批次的研究笔记与候选源码**（99 个子目录）|
| `vendor/` | 20.6 MB | agbcc 编译器 + 两个库 |
| `data/` | 0.1 MB | 构建需要的 `.def` 数据文件 |
| `analysis/` | 少量 | 3 个构建必需的 Python 脚本 |

## 源码规模

```
src/          59 个 .cc 在根目录      （场景、农场、物品等）
              code_entities_08034CEC/  178 个 .cc + 30 个 .s
              code_entities_0803D698/    2 个 .cc（31 个角色状态函数）
              code_entities/            23 个 .s
asm/          14 个 .s
```

## 怎么构建

需要 `C:\msys64\usr\bin`（GNU make）与 `C:\ARMGNU\bin`（arm-none-eabi 工具链）：

```powershell
$env:Path = "C:\msys64\usr\bin;C:\ARMGNU\bin;" + $env:Path
cd D:\HMcnDecom\recon\fomt_cn
make
make compare
```

`make compare` 的期望输出：

```
hmcn.gba: OK
```

意思是：用这些源码编译出来的 ROM 与原始 ROM **逐字节相同**。

> 已实测：本目录从零 `make` 到 `make compare` 通过。

## 审查时值得注意的点

1. **`src/` 里的 `.cc` 全部经过逐字节验证** —— 不是"看起来对"，是编译产物与 ROM 完全一致。
2. **`asm/` 里的 `.s` 是占位切片**，内容是 `.byte` 原样搬运；有些在文件末尾用注释附了
   未完成的 C++ 草稿（如 `recon/fomt_cn/assets/cn_fill_041b.s` 里 BB 函数的最佳稿）。
3. **`notes/` 里是过程记录** —— 每个批次的 `NOTES.md` 记录了踩过的坑和找到的写法，
   `clean/` 下是当时的候选源码。这些**不一定都能通过验证**，是研究材料。
4. **`README.md` 有完整的进度统计和待办清单**，包括已知的编译期死锁分类。

## 与开发工作区的同步

本目录是快照，不会自动更新。重新生成的方式（在 `D:\Gba` 里）：

```powershell
git checkout-index -a -f --prefix=D:/HMcnDecom/
# 再补上编译依赖：vendor/、data/、recon/fomt_cn/rom/HMCN_original.gba
```
