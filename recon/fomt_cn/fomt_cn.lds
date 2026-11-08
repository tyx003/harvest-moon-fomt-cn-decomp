OUTPUT_ARCH(arm)

MEMORY
{
    EWRAM (w!x) : ORIGIN = 0x02000000, LENGTH = 256K
    IWRAM (w!x) : ORIGIN = 0x03000000, LENGTH = 32K
    ROM (rx)   : ORIGIN = 0x08000000, LENGTH = 8M
}

SECTIONS
{
    .cn_fill_000 0x08000000 : { *(.cn_fill_000) }
    .cn_fill_001 0x080000C0 : { *(.cn_fill_001) }
    .cn_obj_002 0x0800018C : { */src/main.o(.text) }
    .cn_obj_003 0x080002E0 : { */src/sram_proxy_1.o(.text) }
    .cn_obj_004 0x080004C4 : { */src/interrupt.o(.text) }
    .cn_obj_005 0x0800059C : { */src/new.o(.text) }
    .cn_fill_006 0x08000638 : { *(.cn_fill_006) }
    .cn_obj_007 0x0800063C : { */src/sram_proxy_2.o(.text) }
    .cn_obj_008 0x080007EC : { */src/scene.o(.text) }
    .cn_obj_009 0x0800082C : { */src/scene_main.o(.text) }
    .cn_obj_010_00 0x08000914 : { */intro_scene_08000914.o(.text) }
    .cn_obj_010_01 0x08000D64 : { */intro_scene_08000D64.o(.text) }
    .cn_obj_010_02 0x08000E1C : { */intro_scene_08000E1C.o(.text) }
    .cn_obj_010_03 0x08000F5C : { */intro_scene_08000F5C.o(.text) }
    .cn_obj_010_04 0x08000FF8 : { */intro_scene_08000FF8.o(.text) }
    .cn_obj_010_05 0x080019D8 : { */intro_scene_080019D8.o(.text) }
    .cn_obj_010_06 0x080024E0 : { */intro_scene_080024E0.o(.text) }
    .cn_obj_010_07 0x080035E0 : { */intro_scene_080035E0.o(.text) }
    .cn_obj_010_08 0x08003718 : { */intro_scene_08003718.o(.text) }
    .cn_obj_010_09 0x0800373C : { */intro_scene_0800373C.o(.text) }
    .cn_obj_010_10 0x0800376C : { */intro_scene_0800376C.o(.text) }
    .cn_fill_011 0x080037A8 : { *(.cn_fill_011) }
    .cn_obj_012 0x08007130 : { */hw_08007130.o(.text) }
    .cn_obj_013 0x08007374 : { */hardware_cn.o(.text) }
    .cn_obj_014 0x08009A50 : { */src/farm.o(.text) }
    .cn_obj_015 0x08009F94 : { */src/field.o(.text) }
    .cn_obj_016 0x0800B0BC : { */src/shipping_bin.o(.text) }
    .cn_obj_017 0x0800B2CC : { */src/tool_chest.o(.text) }
    .cn_obj_018 0x0800B640 : { */src/fridge.o(.text) }
    .cn_obj_019 0x0800B8C4 : { */src/shelf.o(.text) }
    .cn_obj_020 0x0800BB40 : { */src/record_player.o(.text) }
    .cn_obj_021 0x0800BC38 : { */src/code_0800BC58.o(.text) }
    .cn_obj_022 0x0800BE50 : { */src/farm_house.o(.text) }
    .cn_obj_023 0x0800C430 : { */src/coop.o(.text) }
    .cn_obj_024 0x0800CD9C : { */src/barn.o(.text) }
    .cn_obj_025 0x0800DB0C : { */src/item.o(.text) }
    .cn_obj_026 0x0800E2C4 : { */src/code_0800E2E4.o(.text) }
    .cn_obj_027 0x0800E334 : { */src/farmer.o(.text) }
    .cn_obj_028 0x0800EFCC : { */src/rucksack_item.o(.text) }
    .cn_obj_029 0x0800F150 : { */src/held_item.o(.text) }
    .cn_obj_030 0x0800F554 : { */src/rucksack.o(.text) }
    .cn_obj_031 0x0800FF6C : { */asm/more_items.o(.text) }
    .cn_obj_032 0x0801002C : { */game_scene_cn.o(.text) }
    .cn_fill_033 0x08010328 : { *(.cn_fill_033) }
    .cn_obj_034 0x0801FB0C : { */src/entity.o(.text) }
    .cn_obj_035 0x0801FDAC : { */src/code_entity_08020018.o(.text) }
    .cn_obj_036 0x0801FDF4 : { */src/code_entities.o(.text) }
    .cn_obj_037 0x08031E70 : { */src/entity_actor.o(.text) }
    .cn_obj_038 0x080321C0 : { */src/code_entities_080320DC.o(.text) }
    .cn_obj_039 0x08034A80 : { */src/npc_entity.o(.text) }
    .cn_obj_040 0x08035114 : { */src/code_entities_08034CEC.o(.text) }
    .cn_fill_041 0x0803A638 : { *(.cn_fill_041) }
    .cn_obj_042 0x0803EB08 : { */src/script_engine.o(.text) }
    .cn_fill_043a1 0x0803F550 : { *(.cn_fill_043a1) }
  .cn_obj_WA    0x08050AE8 : { */src/window_a.o(.text) }
  .cn_fill_043a2 0x08050B18 : { *(.cn_fill_043a2) }
  .cn_obj_W1    0x08050BDC : { */src/window.o(.text) }
  .cn_obj_WB    0x08050BE8 : { */src/window_b.o(.text) }
  .cn_fill_043b 0x08050C24 : { *(.cn_fill_043b) }
  .cn_obj_043d 0x080939E4 : { */src/code_080939E4.o(.text) }
  .cn_fill_043b_b 0x080939EC : { *(.cn_fill_043b_b) }
  .cn_obj_043e 0x08093E80 : { */src/code_08093E80.o(.text) }
  .cn_fill_043b_c 0x08093E88 : { *(.cn_fill_043b_c) }
  .cn_obj_043f 0x08094180 : { */src/code_08094180.o(.text) }
  .cn_fill_043b_d 0x08094188 : { *(.cn_fill_043b_d) }
  .cn_obj_043c 0x080943C0 : { */src/code_080943C0.o(.text) }
  .cn_fill_043b2 0x080943D8 : { *(.cn_fill_043b2) }
    .cn_obj_044 0x0809AB3C : { */src/actor.o(.text) }
    .cn_obj_045 0x0809AB64 : { */src/animal.o(.text) }
    .cn_obj_046 0x0809AD64 : { */src/pet.o(.text) }
    .cn_obj_047 0x0809AE8C : { */src/livestock.o(.text) }
    .cn_obj_048 0x0809B260 : { */src/barn_animal.o(.text) }
    .cn_obj_049 0x0809B40C : { */src/dog.o(.text) }
    .cn_obj_050 0x0809B608 : { */src/horse.o(.text) }
    .cn_obj_051 0x0809B69C : { */src/chicken.o(.text) }
    .cn_obj_052 0x0809B780 : { */src/cow.o(.text) }
    .cn_obj_053 0x0809B8CC : { */src/sheep.o(.text) }
    .cn_obj_054 0x0809BA20 : { */src/code_actor_0809BFE8.o(.text) }
    .cn_obj_055 0x0809BAD8 : { */code_actor_0809BFE8_cn.o(.text) }
    .cn_obj_056 0x0809DD0C : { */src/npc.o(.text) }
    .cn_obj_057 0x0809DE90 : { */src/bachelorette.o(.text) }
    .cn_obj_058 0x0809E060 : { */src/harvest_sprite.o(.text) }
    .cn_fill_059 0x0809E23C : { *(.cn_fill_059) }
    .cn_obj_060 0x080D0D4C : { */src/m4a_1.o(.text) }
    .cn_obj_061 0x080D1968 : { */src/m4a.o(.text) }
    .cn_obj_062 0x080D2F00 : { */asm/code_lib_syscall.o(.text) }
    .cn_obj_063 0x080D2F30 : { */asm/code_lib_sram.o(.text) }
    .cn_obj_064 0x080D30C4 : { */asm/call_via.o(.text) }
    .cn_obj_065 0x080D3100 : { */asm/code_libc_string.o(.text) }
    .cn_fill_066 0x080D3378 : { *(.cn_fill_066) }
    .cn_fill_067 0x080E7A40 : { *(.cn_fill_067) }
    .cn_obj_068 0x080E8A6C : { */src/shipping_bin.o(.rodata) }
    .cn_obj_069 0x080E8AA5 : { */src/record_player.o(.rodata) }
    .cn_obj_070 0x080E8AB4 : { */src/item.o(.rodata) }
    .cn_fill_071 0x080E8B08 : { *(.cn_fill_071) }
    .cn_obj_072 0x080E9EEC : { */src/item_info_tool.o(.rodata) }
    .cn_fill_073 0x080EA2B8 : { *(.cn_fill_073) }
    .cn_obj_074 0x080ED3D8 : { */src/item_info_food.o(.rodata) }
    .cn_fill_075 0x080EDE88 : { *(.cn_fill_075) }
    .cn_obj_076 0x080EF738 : { */src/item_info_article.o(.rodata) }
    .cn_obj_077 0x080EFBAC : { */src/item_info_product.o(.rodata) }
    .cn_fill_078 0x080EFD48 : { *(.cn_fill_078) }
    .cn_fill_079 0x080F0000 : { *(.cn_fill_079) }
    .cn_obj_079a 0x080F96F4 : { */src/script_engine.o(.rodata) }
    .cn_fill_079b 0x080F9708 : { *(.cn_fill_079b) }
    .cn_fill_080 0x084E0CE0 : { *(.cn_fill_080) }
    .cn_fill_081 0x087515A8 : { *(.cn_fill_081) }
    .cn_fill_082 0x0875B900 : { *(.cn_fill_082) }
    .cn_fill_083 0x0877F610 : { *(.cn_fill_083) }
    .cn_fill_084 0x0877FE58 : { *(.cn_fill_084) }
    .cn_fill_085 0x08780000 : { *(.cn_fill_085) }
    .cn_fill_086 0x08792D20 : { *(.cn_fill_086) }
    .cn_fill_087 0x087B0000 : { *(.cn_fill_087) }
    .cn_fill_088 0x087BB100 : { *(.cn_fill_088) }

    .ewram_bss (NOLOAD) : ALIGN(4)
    {
        . = ALIGN(4); */sound_data.o(.sbss);
        . += 0xC80;   /* sound_data 的 .sbss 预留 0xC80 字节 */
        . = ALIGN(4); */m4a.o(.gSoundInfo);
        . = ALIGN(4); */m4a.o(.gMPlayJumpTable);
        . = ALIGN(4); */m4a.o(.gCgbChans);
        . = ALIGN(4); */m4a.o(.gMusicPlayerA);
        . = ALIGN(4); */m4a.o(.gMusicPlayerB);
        . = ALIGN(4); */m4a.o(.gMusicPlayerC);
        . = ALIGN(4); */m4a.o(.gMusicPlayerE);
        . = ALIGN(4); */m4a.o(.gMPlayMemAccArea);
        . = ALIGN(4); */m4a.o(.gMusicPlayerD);
        __ewram_bss_end = .;
    } > EWRAM

    .bss (NOLOAD) : ALIGN(4)
    {
        . = ALIGN(4); */m4a.o(.bss);
        . = ALIGN(4); */m4a_1.o(.bss);
    } > IWRAM

    /DISCARD/ : { *(*) }
}
