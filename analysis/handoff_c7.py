p = r'D:\Gba\recon\HANDOFF.md'
s = open(p, encoding='utf-8').read()
s = s.replace('| CN 代码层 | 🟡 64 个 object 里 **53 个**已真实迁移（含 2 个连 `.rodata` 一起），ROM 仍逐字节 OK |',
              '| CN 代码层 | 🟡 64 个 object 里 **55 个**已真实迁移（含 2 个连 `.rodata` 一起），ROM 仍逐字节 OK |')
s = s.replace('| 参与链接的 Stan 目标文件 | 53 个（+14 个 CN 自建 `.o`，见 §10-C5/C6） |',
              '| 参与链接的 Stan 目标文件 | 55 个（+16 个 CN 自建 `.o`，见 §10-C5/C6） |')
s = s.replace('- [x] **53 个 object 迁移**，每步都有 `make compare` 回归',
              '- [x] **55 个 object 迁移**，每步都有 `make compare` 回归')
s = s.replace('- [ ] 剩余 **11 个 object**（清单见 §10）', '- [ ] 剩余 **9 个 object**（清单见 §10）')
s = s.replace('## 10. 剩余 11 个 object（2026-10-22 20:05 更新）', '## 10. 剩余 9 个 object（2026-10-22 21:00 更新）')
s = s.replace('现在 `placements.txt` 53 条，**已迁移 51 个 object**，两边 compare 全 OK。',
              '现在 `placements.txt` 57 条，**已迁移 55 个 object**，两边 compare 全 OK。')
s = s.replace('现在 `placements.txt` 55 条，**已迁移 53 个 object**，两边 compare 全 OK。',
              '现在 `placements.txt` 57 条，**已迁移 55 个 object**，两边 compare 全 OK。')

anchor = '### D. 处理优先级'
add = """### C7. 2026-10-22 21:00 `m4a.o` / `m4a_1.o` 也拿下了

上次说「m4a 有 1 处 0xD2BB9 真实差异、不是重定位能修的」，**这次用 v2 流程直接 residual=0**：

```bash
python analysis/migrate_obj2.py src/m4a.o       # residual 0
python analysis/migrate_obj2.py src/m4a_1.o     # residual 0
```

两个 placement：

```
0x080D0D4C 0xC1C  cn:m4a_1_cn.o
0x080D1968 0x1598 cn:m4a_cn.o
```

**过程中修的两个工具问题**（`migrate_obj2.py`）：

1. `.s` 里 `.include "six/asm/..."` 需要 Stan 的 include 路径，`as` 要加
   `-I <stan> -I <stan>/include -I <stan>/tools/libsix/include`
2. `src/` 下既有 `.s` 源（`m4a_1.s`）也有编译产物（`build/src/m4a.s`），
   `src_s()` 要先找源目录里的 `.s`

**教训**：之前把「1 字节差异」判成“不是重定位能修的”，其实是旧 `fix_calls.py`
漏了某些重定位类型；v2 把所有重定位位置直接抄 ROM，就不存在漏判了。
以后再遇到“很小的残差”，先跑一遍 v2 再说。

### D. 处理优先级"""
assert anchor in s
s = s.replace(anchor, add, 1)

for old_row in ['| `src/m4a.o` | 0x0D2BB9 一处真实差异 | 暂缓（见 §10-C3） |\n',
                '| `src/m4a.o` | `0xD2BB9` 一处真实差异 |\n',
                '| `src/m4a_1.o` | 缺 `.s`，要从 `m4a.c` 重新生成 |\n']:
    s = s.replace(old_row, '')

open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
