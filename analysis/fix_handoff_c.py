p = r'D:\Gba\recon\HANDOFF.md'
s = open(p, encoding='utf-8').read()
i = s.index('### A. 还剩: 需要重估起点 / 有真实差异')
j = s.index('### C. 已确认的两类真差异')
new = """### A. 还剩 12 个（2026-10-22 19:40 复核后）

先把结论说清楚：**这 12 个都不是工具问题，而是「内容真的不一样」。**
用 `find_start.py`（首 64 字节滑动窗口）复核了起点：

| object | 首 64 字节匹配 | 结论 |
|---|---|---|
| `asm/game_state.o` | 0.97 @0x08010328 | **起点是对的** |
| `asm/code_0803A8A4.o` | 1.00 @0x0803A638 | **起点是对的** |
| `asm/code_809E804.o` | 1.00 @0x0809E23C | **起点是对的** |
| `src/field.o` | 1.00 @0x08009F94 | **起点是对的** |
| `asm/code_0803EE94.o` | 0.78 @0x0803F550 | 起点基本对 |
| `asm/intro_scene.o` | 0.88 @0x08000914 | 起点基本对 |
| `asm/new_game.o` | 0.48 @0x080037A6 | 起点存疑 |

但用 `migrate_obj2.py` 打补丁后的残余差异是：

| object | 大小 | 残差 | 说明 |
|---|---|---|---|
| `asm/code_0803EE94.o` | 374,824 | **280,116** | 内容差 75%，主体是数据/资源，不是同构代码 |
| `asm/code_809E804.o` | 208,272 | **112,338** | 同上 |
| `asm/game_state.o` | 64,048 | **48,558** | 同上 |
| `asm/code_0803A8A4.o` | 17,904 | 8,730 | 同上 |
| `asm/intro_scene.o` | 11,892 | 3,067 | 同上 |
| `src/field.o` | 4,432 | 1,127 | 有真实差异 |
| `src/barn.o` | 3,440 | 68 | 有真实差异 |
| `src/code_0800E2E4.o` | 112 | 3 | 有真实差异 |

**`src/code_0800E2E4.o` 的 3 字节差异已经看明白了**：

```
ROM  +0x10: 48 00 40 18   lsls r0,r1,#1 ; adds r0,r0,r1   → x*3 + y
ours +0x10: c8 00 40 1a   lsrs r0,r0,#3 ; subs r0,r0,r1   → (x>>3) - y
```

CN 版这里是 `id*3 + base`（12 字节步长），Stan 的源码编译出来是另一套算法
→ **CN 版的 `code_0800E2E4.cc` 和上游不是同一份源码**，不改源码不可能对上。

---

### B. 另外 4 个

| object | 情况 |
|---|---|
| `src/new.o` | **CN 版结构不同**：CN 里 new.o 只有 0x30 字节（0x0800059C–0x080005CC），紧接 `pure_virtual.o`(0x080005CC)；USA 版是 0x9C 字节。同一对象无法整块放 |
| `src/m4a.o` | `0xD2BB9` 一处真实差异（§10-C3） |
| `src/m4a_1.o` | 缺 `.s`，要从 `m4a.c` 重新生成 |
| `libgcc(_call_via_rX.o)` | ✅ **已迁移**（2026-10-22 19:35）：从 `libgcc.a` 里 `ar x` 出成员，存成 `cn_obj/libgcc_call_via.o`，placement `0x080D30C4 0x3C cn:libgcc_call_via.o` |

"""
s = s[:i] + new + s[j:]
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
