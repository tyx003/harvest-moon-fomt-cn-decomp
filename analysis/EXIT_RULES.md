# 出口格 → 目标地图（完整规则）

> 已用 mGBA 运行时验证 + 106 条静态记录交叉确认

## 规则

```
1. 地形属性低16位 = exit_id (>2)
2. 脚本索引 = exit_id / 4          ← 注意是 /4，不是 /2
3. 该脚本里有 call 0x016(loc, x, y)
4. 目标地图 = 0x0803A638(loc)
```

**出口格可以在地图内部，不一定在边界上。**
牧场 (0/1) 的两个出口：
```
0x0298  (30-35, 87)    底边   → loc 3  → 后山
0x02B0  (37-47, 4-5)   内部   → loc 7  → 南矿石镇
```

## 完整链路

```
玩家踩到出口格 (attr 低16位 > 2)
  → 脚本索引 = exit_id / 4
  → 执行该脚本的 call 0x016(loc, x, y)
      VM 栈压入 (loc, x, y)
  → 0x0803FFB8   call 0x016 处理器
       pop r3, r2, r1
  → 0x080121B0   BuildDescriptor(engine, loc, x, y)
       descriptor[0] = loc & 0x3FF
       descriptor[1..2] = x（位域）
       descriptor[3..4] = y（位域）
  → 0x08019980   Warp2(obj, descriptor)
       if (descriptor[0] & 0x3FF) <= 2 → 不切图
  → 0x080A5114   Warp(dest, descriptor)
  → 0x080A5198   LoadMap
       dest->map = 0x0803A638(dest->loc)
       写入 0x02005CFC
```

## loc → 地图（0x0803A638）

```
loc <= 51:  handler = u32[0x0803A6B0 + loc*4]
            返回 handler(r4)
            r4==3 → 冬天地图，否则 → 夏天

loc >  51:  另一条分支
            loc 52..307 → r4 = loc - 52,  flag = 0
            loc 308..563 → r4 = loc - 308, flag = 1
            然后一串 if 链返回地图号
```

## 已验证的 loc

| loc | 夏天 | 冬天 | 地点 |
|---:|---:|---:|---|
| 0 | 14 | 15 | 后山左侧 |
| 1 | 8 | 9 | 海滩 |
| 2 | 0 | 1 | 牧场 |
| 3 | 12 | 13 | 后山 |
| 4 | 10 | 11 | 矮人森林 |
| 5 | 4 | 5 | 北矿石镇 |
| 6 | 2 | 3 | 广场 |
| 7 | 6 | 7 | 南矿石镇 |
| 8 | 16 | 17 | 山顶 |
| 12 | 31 | 31 | **教堂**（已确认） |
| 15 | 25 | 25 | 杂货屋 |
| 19 | 29 | 29 | 诊所 |
| 21 | 22 | 22 | 酒馆 |
| **55** | — | — | **冬矿洞**（待探索） |
| **112** | — | — | **正常矿洞**（待探索） |

**矿洞**：level0 固定大小、随机生成的地图，特殊机制，以后再研究。

## 产物

| 文件 | 内容 |
|---|---|
| `analysis/exits_all.txt` | 106 条出口的可读报告 |
| `analysis/exits_all.tsv` | 同上，TSV |
| `analysis/loc_to_map.txt` | 52 个 loc 的 handler 和返回值 |
| `analysis/trace_warps.lua` | mGBA 切图追踪脚本 |

## 加一条新路

```
1. 在地形里放出口格：attr = (0 << 16) | exit_id
   要求 exit_id > 2 且 exit_id 是 4 的倍数（脚本索引 = exit_id/4）
2. 脚本表 [exit_id/4] 指向新脚本
3. 新脚本：
     push8 <loc>        ; 或 push16
     push16 <x>
     push16 <y>
     call 0x016
     end
```

脚本表没有空位，但可以顶掉未使用的事件 id（有 966 个可选），
新脚本写到 ROM 空闲区 `0x087BB100+`。