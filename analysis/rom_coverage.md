# ROM 覆盖清单

由 `analysis/gen_rom_coverage.py` 生成（数据源：`fomt_cn.lds` + `hmcn.elf`）。

- 覆盖：`0x08000000` .. `0x08800000`，共 `0x800000` 字节 = 整个 8 MB ROM
- 段数 **91**，间隙 **0**

| 来源类型 | 字节数 | 占比 |
|---|---:|---:|
| ROM 原始字节资产 | `0x7D1258` | 97.71% |
| C/C++ 源码 | `0x23110` | 1.71% |
| CN 反汇编源码 | `0x7C50` | 0.38% |
| C 源码 | `0x1598` | 0.07% |
| 汇编源码 | `0x1574` | 0.07% |
| C/C++ 数据表 | `0x153C` | 0.06% |

说明：
- **ROM 原始字节资产**：`assets/*.s` 里的 `.incbin "HMCN.gba", ...`，即原 ROM 字节的拷贝；
- **C/C++ 源码**的「冻结」列 = 对象 `.text` 中**没有符号**的部分（即 `asm(...)` 里原样嵌入的机器码），由 `nm -S` 符号合计与段大小之差估算；
- 若某对象整段都是冻结块，符号合计为 0，冻结比例为 100%。

## 逐段清单

| # | 地址 | 大小 | 链接段 | 来源文件 | 类型 | 冻结 / 备注 |
|---:|---|---:|---|---|---|---|
| 1 | `0x08000000` | `0x000C0` | `.cn_fill_000` | `-` | ROM 原始字节资产 |  |
| 2 | `0x080000C0` | `0x000CC` | `.cn_fill_001` | `-` | ROM 原始字节资产 |  |
| 3 | `0x0800018C` | `0x00154` | `.cn_obj_002` | `asm/main.s` | 汇编源码 |  |
| 4 | `0x080002E0` | `0x001E4` | `.cn_obj_003` | `asm/sram_proxy_1.s` | 汇编源码 |  |
| 5 | `0x080004C4` | `0x000D8` | `.cn_obj_004` | `src/interrupt.cc` | C/C++ 源码 |  |
| 6 | `0x0800059C` | `0x0009C` | `.cn_obj_005` | `src/new.cc` | C/C++ 源码 |  |
| 7 | `0x08000638` | `0x00004` | `.cn_fill_006` | `-` | ROM 原始字节资产 |  |
| 8 | `0x0800063C` | `0x001B0` | `.cn_obj_007` | `cn_src/sram_proxy_2_cn.s` | CN 反汇编源码 |  |
| 9 | `0x080007EC` | `0x00040` | `.cn_obj_008` | `src/scene.cc` | C/C++ 源码 |  |
| 10 | `0x0800082C` | `0x000E8` | `.cn_obj_009` | `asm/scene.s` | 汇编源码 |  |
| 11 | `0x08000914` | `0x02E94` | `.cn_obj_010` | `cn_src/intro_scene_cn.s` | CN 反汇编源码 |  |
| 12 | `0x080037A8` | `0x03988` | `.cn_fill_011` | `-` | ROM 原始字节资产 |  |
| 13 | `0x08007130` | `0x00244` | `.cn_obj_012` | `assets/hw_08007130.s` | ROM 原始字节资产 | hardware 0x244 的 .incbin |
| 14 | `0x08007374` | `0x026DC` | `.cn_obj_013` | `cn_src/hardware_cn.s` | CN 反汇编源码 |  |
| 15 | `0x08009A50` | `0x00544` | `.cn_obj_014` | `src/farm.cc` | C/C++ 源码 |  |
| 16 | `0x08009F94` | `0x01128` | `.cn_obj_015` | `src/field.cc` | C/C++ 源码 | 含 2308 字节 CN 原始字节拼接 |
| 17 | `0x0800B0BC` | `0x00210` | `.cn_obj_016` | `src/shipping_bin.cc` | C/C++ 源码 |  |
| 18 | `0x0800B2CC` | `0x00374` | `.cn_obj_017` | `src/tool_chest.cc` | C/C++ 源码 |  |
| 19 | `0x0800B640` | `0x00284` | `.cn_obj_018` | `src/fridge.cc` | C/C++ 源码 |  |
| 20 | `0x0800B8C4` | `0x0027C` | `.cn_obj_019` | `src/shelf.cc` | C/C++ 源码 |  |
| 21 | `0x0800BB40` | `0x000F8` | `.cn_obj_020` | `src/record_player.cc` | C/C++ 源码 |  |
| 22 | `0x0800BC38` | `0x00218` | `.cn_obj_021` | `src/code_0800BC58.cc` | C/C++ 源码 |  |
| 23 | `0x0800BE50` | `0x005E0` | `.cn_obj_022` | `src/farm_house.cc` | C/C++ 源码 | 冻结 `0x2C` (3%) |
| 24 | `0x0800C430` | `0x0096C` | `.cn_obj_023` | `src/coop.cc` | C/C++ 源码 | 冻结 `0x2C` (2%) |
| 25 | `0x0800CD9C` | `0x00D70` | `.cn_obj_024` | `src/barn.cc` | C/C++ 源码 | 冻结 `0x2E` (1%)；含 340 字节 CN 原始字节拼接 |
| 26 | `0x0800DB0C` | `0x007B8` | `.cn_obj_025` | `src/item.cc` | C/C++ 源码 | 冻结 `0x24` (2%) |
| 27 | `0x0800E2C4` | `0x00070` | `.cn_obj_026` | `src/code_0800E2E4.cc` | C/C++ 源码 |  |
| 28 | `0x0800E334` | `0x00C98` | `.cn_obj_027` | `src/farmer.cc` | C/C++ 源码 | 冻结 `0x2A` (1%) |
| 29 | `0x0800EFCC` | `0x00184` | `.cn_obj_028` | `src/rucksack_item.cc` | C/C++ 源码 |  |
| 30 | `0x0800F150` | `0x00404` | `.cn_obj_029` | `src/held_item.cc` | C/C++ 源码 |  |
| 31 | `0x0800F554` | `0x00A18` | `.cn_obj_030` | `src/rucksack.cc` | C/C++ 源码 | 冻结 `0x22` (1%) |
| 32 | `0x0800FF6C` | `0x000C0` | `.cn_obj_031` | `asm/more_items.s` | 汇编源码 |  |
| 33 | `0x0801002C` | `0x002FC` | `.cn_obj_032` | `cn_src/game_scene_cn.s` | CN 反汇编源码 |  |
| 34 | `0x08010328` | `0x0F7E4` | `.cn_fill_033` | `-` | ROM 原始字节资产 |  |
| 35 | `0x0801FB0C` | `0x002A0` | `.cn_obj_034` | `src/entity.cc` | C/C++ 源码 | 冻结 `0x14` (3%) |
| 36 | `0x0801FDAC` | `0x00048` | `.cn_obj_035` | `src/code_entity_08020018.cc` | C/C++ 源码 |  |
| 37 | `0x0801FDF4` | `0x1207C` | `.cn_obj_036` | `src/code_entities.cc` | C/C++ 源码 | 冻结 `0x11022` (94%) |
| 38 | `0x08031E70` | `0x00350` | `.cn_obj_037` | `src/entity_actor.cc` | C/C++ 源码 |  |
| 39 | `0x080321C0` | `0x028C0` | `.cn_obj_038` | `src/code_entities_080320DC.cc` | C/C++ 源码 | 冻结 `0x28C0` (100%) |
| 40 | `0x08034A80` | `0x00694` | `.cn_obj_039` | `src/npc_entity.cc` | C/C++ 源码 |  |
| 41 | `0x08035114` | `0x05524` | `.cn_obj_040` | `src/code_entities_08034CEC.cc` | C/C++ 源码 | 冻结 `0x5524` (100%) |
| 42 | `0x0803A638` | `0x044D0` | `.cn_fill_041` | `-` | ROM 原始字节资产 |  |
| 43 | `0x0803EB08` | `0x00A48` | `.cn_obj_042` | `src/script_engine.cc` | C/C++ 源码 |  |
| 44 | `0x0803F550` | `0x5B5EC` | `.cn_fill_043` | `-` | ROM 原始字节资产 |  |
| 45 | `0x0809AB3C` | `0x00028` | `.cn_obj_044` | `src/actor.cc` | C/C++ 源码 |  |
| 46 | `0x0809AB64` | `0x00200` | `.cn_obj_045` | `src/animal.cc` | C/C++ 源码 |  |
| 47 | `0x0809AD64` | `0x00128` | `.cn_obj_046` | `src/pet.cc` | C/C++ 源码 |  |
| 48 | `0x0809AE8C` | `0x003D4` | `.cn_obj_047` | `src/livestock.cc` | C/C++ 源码 |  |
| 49 | `0x0809B260` | `0x001AC` | `.cn_obj_048` | `src/barn_animal.cc` | C/C++ 源码 |  |
| 50 | `0x0809B40C` | `0x001FC` | `.cn_obj_049` | `src/dog.cc` | C/C++ 源码 |  |
| 51 | `0x0809B608` | `0x00094` | `.cn_obj_050` | `src/horse.cc` | C/C++ 源码 |  |
| 52 | `0x0809B69C` | `0x000E4` | `.cn_obj_051` | `src/chicken.cc` | C/C++ 源码 |  |
| 53 | `0x0809B780` | `0x0014C` | `.cn_obj_052` | `src/cow.cc` | C/C++ 源码 |  |
| 54 | `0x0809B8CC` | `0x00154` | `.cn_obj_053` | `src/sheep.cc` | C/C++ 源码 |  |
| 55 | `0x0809BA20` | `0x000B8` | `.cn_obj_054` | `src/code_actor_0809BFE8.cc` | C/C++ 源码 |  |
| 56 | `0x0809BAD8` | `0x02234` | `.cn_obj_055` | `cn_src/code_actor_0809BFE8_cn.s` | CN 反汇编源码 |  |
| 57 | `0x0809DD0C` | `0x00184` | `.cn_obj_056` | `src/npc.cc` | C/C++ 源码 |  |
| 58 | `0x0809DE90` | `0x001D0` | `.cn_obj_057` | `src/bachelorette.cc` | C/C++ 源码 |  |
| 59 | `0x0809E060` | `0x001DC` | `.cn_obj_058` | `src/harvest_sprite.cc` | C/C++ 源码 | 冻结 `0x18` (5%) |
| 60 | `0x0809E23C` | `0x32B10` | `.cn_fill_059` | `-` | ROM 原始字节资产 |  |
| 61 | `0x080D0D4C` | `0x00C1C` | `.cn_obj_060` | `src/m4a_1.s` | 汇编源码 |  |
| 62 | `0x080D1968` | `0x01598` | `.cn_obj_061` | `src/m4a.c` | C 源码 |  |
| 63 | `0x080D2F00` | `0x00030` | `.cn_obj_062` | `asm/code_lib_syscall.s` | 汇编源码 |  |
| 64 | `0x080D2F30` | `0x00194` | `.cn_obj_063` | `asm/code_lib_sram.s` | 汇编源码 |  |
| 65 | `0x080D30C4` | `0x0003C` | `.cn_obj_064` | `asm/call_via.s` | 汇编源码 |  |
| 66 | `0x080D3100` | `0x00278` | `.cn_obj_065` | `asm/code_libc_string.s` | 汇编源码 |  |
| 67 | `0x080D3378` | `0x146C8` | `.cn_fill_066` | `-` | ROM 原始字节资产 |  |
| 68 | `0x080E7A40` | `0x0102C` | `.cn_fill_067` | `-` | ROM 原始字节资产 |  |
| 69 | `0x080E8A6C` | `0x00039` | `.cn_obj_068` | `src/shipping_bin.cc` | C/C++ 数据表 |  |
| 70 | `0x080E8AA5` | `0x0000F` | `.cn_obj_069` | `src/record_player.cc` | C/C++ 数据表 |  |
| 71 | `0x080E8AB4` | `0x00054` | `.cn_obj_070` | `src/item.cc` | C/C++ 数据表 |  |
| 72 | `0x080E8B08` | `0x013E4` | `.cn_fill_071` | `-` | ROM 原始字节资产 |  |
| 73 | `0x080E9EEC` | `0x003CC` | `.cn_obj_072` | `src/item_info_tool.cc` | C/C++ 数据表 |  |
| 74 | `0x080EA2B8` | `0x03120` | `.cn_fill_073` | `-` | ROM 原始字节资产 |  |
| 75 | `0x080ED3D8` | `0x00AB0` | `.cn_obj_074` | `src/item_info_food.cc` | C/C++ 数据表 |  |
| 76 | `0x080EDE88` | `0x018B0` | `.cn_fill_075` | `-` | ROM 原始字节资产 |  |
| 77 | `0x080EF738` | `0x00474` | `.cn_obj_076` | `src/item_info_article.cc` | C/C++ 数据表 |  |
| 78 | `0x080EFBAC` | `0x0019C` | `.cn_obj_077` | `src/item_info_product.cc` | C/C++ 数据表 |  |
| 79 | `0x080EFD48` | `0x002B8` | `.cn_fill_078` | `-` | ROM 原始字节资产 |  |
| 80 | `0x080F0000` | `0x096F4` | `.cn_fill_079` | `-` | ROM 原始字节资产 |  |
| 81 | `0x080F96F4` | `0x00014` | `.cn_obj_079a` | `src/script_engine.cc` | C/C++ 数据表 |  |
| 82 | `0x080F9708` | `0x3E75D8` | `.cn_fill_079b` | `-` | ROM 原始字节资产 |  |
| 83 | `0x084E0CE0` | `0x2708C8` | `.cn_fill_080` | `-` | ROM 原始字节资产 |  |
| 84 | `0x087515A8` | `0x0A358` | `.cn_fill_081` | `-` | ROM 原始字节资产 |  |
| 85 | `0x0875B900` | `0x23D10` | `.cn_fill_082` | `-` | ROM 原始字节资产 |  |
| 86 | `0x0877F610` | `0x00848` | `.cn_fill_083` | `-` | ROM 原始字节资产 |  |
| 87 | `0x0877FE58` | `0x001A8` | `.cn_fill_084` | `-` | ROM 原始字节资产 |  |
| 88 | `0x08780000` | `0x12D20` | `.cn_fill_085` | `-` | ROM 原始字节资产 |  |
| 89 | `0x08792D20` | `0x1D2E0` | `.cn_fill_086` | `-` | ROM 原始字节资产 |  |
| 90 | `0x087B0000` | `0x0B100` | `.cn_fill_087` | `-` | ROM 原始字节资产 |  |
| 91 | `0x087BB100` | `0x44F00` | `.cn_fill_088` | `-` | ROM 原始字节资产 |  |

## 汇总

- 已用源码对象（含冻结块）覆盖：`0x25BE4` 字节
- 其中仍是冻结机器码：约 `0x18F28` 字节
- 纯汇编源码（asm/ + cn_src/）：`0x91C4` 字节
- 原样 ROM 资产：`0x7D1258` 字节
