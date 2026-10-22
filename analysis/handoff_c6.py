p = r'D:\Gba\recon\HANDOFF.md'
s = open(p, encoding='utf-8').read()

# 计数
s = s.replace('| CN 代码层 | 🟡 64 个 object 里 **52 个**已真实迁移（含 2 个连 `.rodata` 一起），ROM 仍逐字节 OK |',
              '| CN 代码层 | 🟡 64 个 object 里 **53 个**已真实迁移（含 2 个连 `.rodata` 一起），ROM 仍逐字节 OK |')
s = s.replace('| 参与链接的 Stan 目标文件 | 52 个（+13 个 CN 自建 `.o`，见 §10-C5） |',
              '| 参与链接的 Stan 目标文件 | 53 个（+14 个 CN 自建 `.o`，见 §10-C5/C6） |')
s = s.replace('- [x] **52 个 object 迁移**，每步都有 `make compare` 回归',
              '- [x] **53 个 object 迁移**，每步都有 `make compare` 回归')
s = s.replace('- [ ] 剩余 **12 个 object**（清单见 §10）', '- [ ] 剩余 **11 个 object**（清单见 §10）')
s = s.replace('## 10. 剩余 12 个 object（2026-10-22 19:40 更新）', '## 10. 剩余 11 个 object（2026-10-22 20:05 更新）')

# 新增 C6
anchor = '### D. 处理优先级'
c6 = """### C6. 2026-10-22 20:05 **第一个靠「改源码」迁移成功的对象**

`src/code_0800E2E4.o`（0x0800E2C4，0x70 字节）——之前残差 3 字节，原因已查明并修好。

**差异**（`fd.py` 指令级对齐）：

```
ours 0x800E2D4: lsls r0,r1,#3 ; subs r0,r0,r1     → season*7
ROM  0x800E2D4: lsls r0,r1,#1 ; adds r0,r0,r1     → season*3
ours 0x800E2F4: lsls r0,r1,#2 ...                 → weekday*5
ROM  0x800E2F4: lsls r0,r1,#1 ...                 → weekday*3
```

**原因**：CN 版把季节/星期字符串换成了 **2 字节编码的单个汉字 + NUL = 3 字节**，
所以数组的步长从 7 / 5 变成了 **3**。源码只差两个类型：

```cpp
extern char const gUnk_080F04EE[][3];   // USA 是 [][7]
extern char const gUnk_080F050F[][3];   // USA 是 [][5]
```

**验证**：改完 `migrate_obj2.py` 的 residual 直接变成 **0**。

**落地方式**（不改 Stan 源码，否则 USA 构建会挂）：

```
recon/fomt_cn/cn_cxx/code_0800E2E4.cc    ← CN 版源码（类型已改）
recon/fomt_cn/cn_obj/code_0800E2E4_cn.o  ← 由它编译 + migrate_obj2 打补丁
placements.txt: 0x0800E2C4 0x70 cn:code_0800E2E4_cn.o
```

**这条经验很重要**：带字符串表的对象，CN 版最常见的改动就是
「每字符 1 字节 → 2 字节」，导致数组步长和乘常数变化。
`barn`、`field`、`intro_scene` 里如果出现 `lsls/subs` 组合算步长，先按这个思路查。

### D. 处理优先级"""
assert anchor in s
s = s.replace(anchor, c6, 1)

# 剩余表里去掉 code_0800E2E4
s = s.replace('| `src/code_0800E2E4.o` | 112 | 3 | 有真实差异 |\n', '')
s = s.replace("| `src/code_0800E2E4.o` | 真实代码差异 3 字节（`x*3+y` vs `(x>>3)-y`） |\n", '')
s = s.replace("| `src/code_0800E2E4.o` | `.text` 残 3 字节 | 真实代码差异 |\n", '')

open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('ok')
