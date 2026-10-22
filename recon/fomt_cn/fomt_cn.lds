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
    .cn_obj_002 0x0800018C : { */main_cn.o(.text) }
    .cn_obj_003 0x080002E0 : { */sram_proxy_1.o(.text) }
    .cn_obj_004 0x080004C4 : { */interrupt_cn.o(.text) }
    .cn_fill_005 0x0800059C : { *(.cn_fill_005) }
    .cn_obj_006 0x080005CC : { */pure_virtual.o(.text) }
    .cn_fill_007 0x080005D0 : { *(.cn_fill_007) }
    .cn_obj_008 0x0800063C : { */sram_proxy_2_cn.o(.text) }
    .cn_obj_009 0x080007EC : { */scene_cn.o(.text) }
    .cn_obj_010 0x0800082C : { */scene.o(.text) }
    .cn_fill_011 0x08000914 : { *(.cn_fill_011) }
    .cn_obj_012 0x08007130 : { */hardware.o(.text) }
    .cn_obj_013 0x08007374 : { */hardware_cn.o(.text) }
    .cn_obj_014 0x08009A50 : { */farm.o(.text) }
    .cn_obj_015 0x08009F94 : { */field_cn.o(.text) }
    .cn_obj_016 0x0800B0BC : { */shipping_bin.o(.text) }
    .cn_obj_017 0x0800B2CC : { */tool_chest.o(.text) }
    .cn_obj_018 0x0800B640 : { */fridge.o(.text) }
    .cn_obj_019 0x0800B8C4 : { */shelf.o(.text) }
    .cn_obj_020 0x0800BB40 : { */record_player.o(.text) }
    .cn_obj_021 0x0800BC38 : { */code_0800BC58.o(.text) }
    .cn_obj_022 0x0800BE50 : { */farm_house.o(.text) }
    .cn_obj_023 0x0800C430 : { */coop.o(.text) }
    .cn_fill_024 0x0800CD9C : { *(.cn_fill_024) }
    .cn_obj_025 0x0800DB0C : { */item_cn.o(.text) }
    .cn_obj_026 0x0800E2C4 : { */code_0800E2E4_cn.o(.text) }
    .cn_obj_027 0x0800E334 : { */farmer.o(.text) }
    .cn_obj_028 0x0800EFCC : { */rucksack_item.o(.text) }
    .cn_obj_029 0x0800F150 : { */held_item.o(.text) }
    .cn_obj_030 0x0800F554 : { */rucksack.o(.text) }
    .cn_obj_031 0x0800FF6C : { */more_items.o(.text) }
    .cn_obj_032 0x0801002C : { */game_scene_cn.o(.text) }
    .cn_fill_033 0x08010328 : { *(.cn_fill_033) }
    .cn_obj_034 0x0801FB0C : { */entity.o(.text) }
    .cn_obj_035 0x0801FDAC : { */code_entity_08020018.o(.text) }
    .cn_obj_036 0x0801FDF4 : { */code_entities_cn.o(.text) }
    .cn_obj_037 0x08031E70 : { */entity_actor.o(.text) }
    .cn_obj_038 0x080321C0 : { */code_entities_080320DC_cn.o(.text) }
    .cn_obj_039 0x08034A80 : { */npc_entity.o(.text) }
    .cn_obj_040 0x08035114 : { */code_entities_08034CEC_cn.o(.text) }
    .cn_fill_041 0x0803A638 : { *(.cn_fill_041) }
    .cn_obj_042 0x0803EB08 : { */script_engine_cn.o(.text) }
    .cn_fill_043 0x0803F550 : { *(.cn_fill_043) }
    .cn_obj_044 0x0809AB3C : { */actor.o(.text) }
    .cn_obj_045 0x0809AB64 : { */animal.o(.text) }
    .cn_obj_046 0x0809AD64 : { */pet.o(.text) }
    .cn_obj_047 0x0809AE8C : { */livestock.o(.text) }
    .cn_obj_048 0x0809B260 : { */barn_animal.o(.text) }
    .cn_obj_049 0x0809B40C : { */dog.o(.text) }
    .cn_obj_050 0x0809B608 : { */horse.o(.text) }
    .cn_obj_051 0x0809B69C : { */chicken.o(.text) }
    .cn_obj_052 0x0809B780 : { */cow.o(.text) }
    .cn_obj_053 0x0809B8CC : { */sheep.o(.text) }
    .cn_obj_054 0x0809BA20 : { */code_actor_0809BFE8.o(.text) }
    .cn_obj_055 0x0809BAD8 : { */code_actor_0809BFE8_cn.o(.text) }
    .cn_obj_056 0x0809DD0C : { */npc.o(.text) }
    .cn_obj_057 0x0809DE90 : { */bachelorette.o(.text) }
    .cn_obj_058 0x0809E060 : { */harvest_sprite.o(.text) }
    .cn_fill_059 0x0809E23C : { *(.cn_fill_059) }
    .cn_obj_060 0x080D0D4C : { */m4a_1_cn.o(.text) }
    .cn_obj_061 0x080D1968 : { */m4a_cn.o(.text) }
    .cn_obj_062 0x080D2F00 : { */code_lib_syscall.o(.text) }
    .cn_obj_063 0x080D2F30 : { */code_lib_sram.o(.text) }
    .cn_obj_064 0x080D30C4 : { */libgcc_call_via.o(.text) }
    .cn_obj_065 0x080D3100 : { */code_libc_string.o(.text) }
    .cn_fill_066 0x080D3378 : { *(.cn_fill_066) }
    .cn_fill_067 0x080E7A40 : { *(.cn_fill_067) }
    .cn_obj_068 0x080E8A6C : { */shipping_bin.o(.rodata) }
    .cn_obj_069 0x080E8AA5 : { */record_player.o(.rodata) }
    .cn_fill_070 0x080E8AB4 : { *(.cn_fill_070) }
    .cn_fill_071 0x080F0000 : { *(.cn_fill_071) }
    .cn_fill_072 0x084E0CE0 : { *(.cn_fill_072) }
    .cn_fill_073 0x087515A8 : { *(.cn_fill_073) }
    .cn_fill_074 0x0875B900 : { *(.cn_fill_074) }
    .cn_fill_075 0x0877F610 : { *(.cn_fill_075) }
    .cn_fill_076 0x0877FE58 : { *(.cn_fill_076) }
    .cn_fill_077 0x08780000 : { *(.cn_fill_077) }
    .cn_fill_078 0x08792D20 : { *(.cn_fill_078) }
    .cn_fill_079 0x087B0000 : { *(.cn_fill_079) }
    .cn_fill_080 0x087BB100 : { *(.cn_fill_080) }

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
