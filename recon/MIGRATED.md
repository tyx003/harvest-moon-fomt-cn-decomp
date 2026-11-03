# 已迁移 object 清单（全部通过 `make compare`）

- 校验：`cd recon/fomt_cn && make clean && make && make compare` → `hmcn.gba: OK`
- 同步：`cd ref/fomt && make && make compare` → `fomt.gba: OK`
- 总计 **58 条 placement**（C++ 38 + 汇编 16 + 预编译 4）+ 7 个 `.rodata` 数据段
- 时间：2026-10-22 19:30

## 两张表的区别

`placements.txt` 里写的是**构建产物（.o）的路径**，不是源文件。
例如 `src/actor.o` 指的是 `ref/fomt/build/src/actor.o`，
它由 `ref/fomt/src/actor.cc` 编译而来；`asm/scene.o` 由 `ref/fomt/asm/scene.s` 汇编而来。
下面的「源文件」列才是真正对应到 Stan 仓库里的源。

- **常规**：源文件直接交给工具链编译/汇编后链接
- **CN 自建**：源文件与 USA 同构，但数据地址全部搬到 CN 位置，
  用 §10-C4/C5 的办法重新生成 `.o`（放在 `recon/fomt_cn/cn_obj/`）

---

## 一、C++ 源（.cc）（38 个）

| # | CN 地址 | 大小 | placements 里的对象 | 源文件 | 方式 |
|---|---|---|---|---|---|
| 1 | `0x080004C4` | `0xD8` | `src/interrupt.o` | `src/interrupt.cc` | 编译 |
| 2 | `0x0800059C` | `0x9C` | `src/new.o` | `src/new.cc` | 编译 |
| 3 | `0x080007EC` | `0x40` | `src/scene.o` | `src/scene.cc` | 编译 |
| 4 | `0x08007130` | `0x244` | `src/hardware.o` | `src/hardware.cc` | 编译 |
| 5 | `0x08009A50` | `0x544` | `src/farm.o` | `src/farm.cc` | 编译 |
| 6 | `0x0800B0BC` | `0x210` | `src/shipping_bin.o` | `src/shipping_bin.cc` | 编译 |
| 7 | `0x0800B2CC` | `0x374` | `src/tool_chest.o` | `src/tool_chest.cc` | 编译 |
| 8 | `0x0800B640` | `0x284` | `src/fridge.o` | `src/fridge.cc` | 编译 |
| 9 | `0x0800B8C4` | `0x27C` | `src/shelf.o` | `src/shelf.cc` | 编译 |
| 10 | `0x0800BB40` | `0xF8` | `src/record_player.o` | `src/record_player.cc` | 编译 |
| 11 | `0x0800BC38` | `0x218` | `src/code_0800BC58.o` | `src/code_0800BC58.cc` | 编译 |
| 12 | `0x0800BE50` | `0x5E0` | `src/farm_house.o` | `src/farm_house.cc` | 编译 |
| 13 | `0x0800C430` | `0x96C` | `src/coop.o` | `src/coop.cc` | 编译 |
| 14 | `0x0800DB0C` | `0x7B8` | `src/item.o` | `src/item.cc` | 编译 |
| 15 | `0x0800E2C4` | `0x70` | `src/code_0800E2E4.o` | `src/code_0800E2E4.cc` | 编译 |
| 16 | `0x0800E334` | `0xC98` | `src/farmer.o` | `src/farmer.cc` | 编译 |
| 17 | `0x0800EFCC` | `0x184` | `src/rucksack_item.o` | `src/rucksack_item.cc` | 编译 |
| 18 | `0x0800F150` | `0x404` | `src/held_item.o` | `src/held_item.cc` | 编译 |
| 19 | `0x0800F554` | `0xA18` | `src/rucksack.o` | `src/rucksack.cc` | 编译 |
| 20 | `0x0801FB0C` | `0x2A0` | `src/entity.o` | `src/entity.cc` | 编译 |
| 21 | `0x0801FDAC` | `0x48` | `src/code_entity_08020018.o` | `src/code_entity_08020018.cc` | 编译 |
| 22 | `0x08031E70` | `0x350` | `src/entity_actor.o` | `src/entity_actor.cc` | 编译 |
| 23 | `0x08034A80` | `0x694` | `src/npc_entity.o` | `src/npc_entity.cc` | 编译 |
| 24 | `0x0809AB3C` | `0x28` | `src/actor.o` | `src/actor.cc` | 编译 |
| 25 | `0x0809AB64` | `0x200` | `src/animal.o` | `src/animal.cc` | 编译 |
| 26 | `0x0809AD64` | `0x128` | `src/pet.o` | `src/pet.cc` | 编译 |
| 27 | `0x0809AE8C` | `0x3D4` | `src/livestock.o` | `src/livestock.cc` | 编译 |
| 28 | `0x0809B260` | `0x1AC` | `src/barn_animal.o` | `src/barn_animal.cc` | 编译 |
| 29 | `0x0809B40C` | `0x1FC` | `src/dog.o` | `src/dog.cc` | 编译 |
| 30 | `0x0809B608` | `0x94` | `src/horse.o` | `src/horse.cc` | 编译 |
| 31 | `0x0809B69C` | `0xE4` | `src/chicken.o` | `src/chicken.cc` | 编译 |
| 32 | `0x0809B780` | `0x14C` | `src/cow.o` | `src/cow.cc` | 编译 |
| 33 | `0x0809B8CC` | `0x154` | `src/sheep.o` | `src/sheep.cc` | 编译 |
| 34 | `0x0809BA20` | `0xB8` | `src/code_actor_0809BFE8.o` | `src/code_actor_0809BFE8.cc` | 编译 |
| 35 | `0x0809DD0C` | `0x184` | `src/npc.o` | `src/npc.cc` | 编译 |
| 36 | `0x0809DE90` | `0x1D0` | `src/bachelorette.o` | `src/bachelorette.cc` | 编译 |
| 37 | `0x0809E060` | `0x1DC` | `src/harvest_sprite.o` | `src/harvest_sprite.cc` | 编译 |
| 38 | `0x080D1968` | `0x1598` | `src/m4a.o` | `src/m4a.c` | 编译 |

---

## 二、汇编源（.s）（16 个）

| # | CN 地址 | 大小 | placements 里的对象 | 源文件 | 方式 |
|---|---|---|---|---|---|
| 1 | `0x0800018C` | `0x154` | `asm/main.o` | `asm/main.s` | 编译 |
| 2 | `0x080002E0` | `0x1E4` | `asm/sram_proxy_1.o` | `asm/sram_proxy_1.s` | 编译 |
| 3 | `0x0800063C` | `0x1B0` | `cn:sram_proxy_2_cn.o` | `asm/sram_proxy_2.s` | cn_src 汇编 |
| 4 | `0x0800082C` | `0xE8` | `asm/scene.o` | `asm/scene.s` | 编译 |
| 5 | `0x08000914` | `0x2E94` | `cn:intro_scene_cn.o` | `cn_src/intro_scene_cn.s` | cn_src 汇编 |
| 6 | `0x08007374` | `0x26DC` | `cn:hardware_cn.o` | `asm/hardware.s` | cn_src 汇编 |
| 7 | `0x0800FF6C` | `0xC0` | `asm/more_items.o` | `asm/more_items.s` | 编译 |
| 8 | `0x0801002C` | `0x2FC` | `cn:game_scene_cn.o` | `asm/game_scene.s` | cn_src 汇编 |
| 9 | `0x0801FDF4` | `0x1207C` | `cn:code_entities_cn.o` | `asm/code_entities.s` | cn_src 汇编 |
| 10 | `0x080321C0` | `0x28C0` | `cn:code_entities_080320DC_cn.o` | `asm/code_entities_080320DC.s` | cn_src 汇编 |
| 11 | `0x08035114` | `0x5524` | `cn:code_entities_08034CEC_cn.o` | `asm/code_entities_08034CEC.s` | cn_src 汇编 |
| 12 | `0x0809BAD8` | `0x2234` | `cn:code_actor_0809BFE8_cn.o` | `asm/code_actor_0809BFE8.s` | cn_src 汇编 |
| 13 | `0x080D0D4C` | `0xC1C` | `src/m4a_1.o` | `src/m4a_1.s` | 编译 |
| 14 | `0x080D2F00` | `0x30` | `asm/code_lib_syscall.o` | `asm/code_lib_syscall.s` | 编译 |
| 15 | `0x080D2F30` | `0x194` | `asm/code_lib_sram.o` | `asm/code_lib_sram.s` | 编译 |
| 16 | `0x080D3100` | `0x278` | `asm/code_libc_string.o` | `asm/code_libc_string.s` | 编译 |

---

## 三、预编译对象（无源码 / 源码+补丁）（4 个）

| # | CN 地址 | 大小 | placements 里的对象 | 源文件 | 方式 |
|---|---|---|---|---|---|
| 1 | `0x08009F94` | `0x1128` | `cn:field_cn.o` | `field_cn.o` | 预编译 |
| 2 | `0x0800CD9C` | `0xD70` | `cn:barn_cn.o` | `barn_cn.o` | 预编译 |
| 3 | `0x0803EB08` | `0xA48` | `cn:script_engine_cn.o` | `script_engine_cn.o` | 预编译 |
| 4 | `0x080D30C4` | `0x3C` | `cn:libgcc_call_via.o` | `libgcc_call_via.o` | 预编译 |

---

---

## 四、尚未迁移（12 个）

| # | object | USA 起点 | 大小 | CN 起点 | match | 卡在哪 |
|---|---|---|---|---|---|---|
| 1 | `src/pure_virtual.o` | `0x08000638` | `4` | `0x080005CC` | 1.0 | 起点错 / 缺符号 |
| 2 | `asm/new_game.o` | `0x08003788` | `14752` | `0x080037A0` | 0.3502 | 起点存疑（0.48）+ 真实差异 |
| 3 | `asm/game_state.o` | `0x08010348` | `64048` | `0x08010328` | 0.1374 | 真实差异 48558 字节（起点已确认正确） |
| 4 | `asm/code_0803A8A4.o` | `0x0803A8A4` | `17904` | `0x0803A638` | 0.4204 | 真实差异 8730 字节（起点已确认正确） |
| 5 | `asm/code_0803EE94.o` | `0x0803F8DC` | `374824` | `0x0803F550` | 0.1036 | 真实差异 280116 字节（主体是数据） |
| 6 | `asm/code_809E804.o` | `0x0809E804` | `208272` | `0x0809E23C` | 0.3587 | 真实差异 112338 字节（主体是数据） |

合计字节：**679804**（0xA5F7C）
