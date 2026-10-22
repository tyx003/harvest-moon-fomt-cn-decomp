import re
p = r'D:\Gba\recon\HANDOFF.md'
s = open(p, encoding='utf-8').read()
old_start = s.index('### A. 字节不同（13 个）')
old_end = s.index('### B. 链接失败（11 个）')
new = """### 已迁移（2026-10-22 19:10 之后新增 12 个）

`src/item.o`、`src/scene.o`、`src/script_engine.o`、
`asm/main.o`、`asm/interrupt.o`、`asm/sram_proxy_2.o`、`asm/game_scene.o`、
`asm/hardware.o`、`asm/code_actor_0809BFE8.o`、
`asm/code_entities.o`、`asm/code_entities_080320DC.o`、`asm/code_entities_08034CEC.o`

做法见 §10-C4 / §10-C5。`asm/*` 那批用 `--force`（`.s` 本身就是反汇编转录，
残余字节直接取 ROM）。

### A. 还剩: 需要重估起点 / 有真实差异

| object | 状态 | 卡在哪 |
|---|---|---|
| `src/barn.o` | `.text` 残 68 字节 | 真实代码差异 |
| `src/code_0800E2E4.o` | `.text` 残 3 字节 | 真实代码差异 |
| `src/new.o` | `.text` 残 0 | **起点错了**：0x0800059C+0x9C 压到 `pure_virtual.o`(0x080005CC) |
| `src/field.o` | sameCN 0.513 | 起点可疑 |
| `asm/intro_scene.o` | sameCN 0.603 | 起点可疑 |
| `asm/new_game.o` | sameCN 0.308 | 起点错 |
| `asm/game_state.o` | sameCN 0.130 | 起点错（已重估到 0x080100DC，仍差） |
| `asm/code_0803A8A4.o` | match 0.420 | 起点错 |
| `asm/code_0803EE94.o` | 0.093 | 起点错（重估到 0x0803F704，仍缺符号） |
| `asm/code_809E804.o` | 0.331 | 起点错 |
| `src/m4a.o` | 已在之前迁移？否 | 0xD2BB9 一处真实差异，暂缓 |
| `src/m4a_1.o` | 无 .s | 待查 |
| `libgcc(_call_via_rX.o)` | archive 成员 | lds 选择器问题 |

"""
s = s[:old_start] + new + s[old_end:]
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
