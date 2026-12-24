/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_SetReservedRange func_080071C4
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_08007A30 func_08007A30
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define SceneContext_Construct func_0800844C
#define SoundManager_Unresolved_08008B5C func_08008B5C
// ===========================================================================
// func_08000914 @ 0x08000914 —— IntroScene ctx 构造函数
// 1104 B = 函数体 924（0x08000914..0x08000CB0）+ 字面池 45 字（0x08000CB0..0x08000D64）
//
// 语义：工厂 func_08003718 调 mem->ctx = func_08000914(__builtin_new(0x6D34))；
// 本函数初始化过场动画上下文（3 个 SprRes + 14 个 Anim + 2 个 gfx 上下文 +
// 22 个精灵槽 + 尾部 4 个清零）并返回 mem 本身。
// Keep the init helpers inline: agbcp then emits the literal pool after the return.
#include "prelude.h"

// --- 被调函数（原型按调用点反推，全仓库此前无声明，见 notes/u4 §4）---------
EC void SceneContext_Construct(void * self);                       // 基类构造：self->[4] = vtable
EC void SoundManager_Unresolved_08008B5C(void * self, u32 index);            // self->[0] = func_08008B2C(index)
EC void Unpack(void * src, void * dst);                   // 0x080D07E4 LZ 解压
EC void func_0805E410(void * self, void * src);           // SprRes 构造（0x30 字节）
EC void func_0805E568(void * self, void * res, u32 w, u32 h); // Anim 初始化（0x20 字节）
EC void TilePaletteManager_TilePool_Construct(void * self);                       // 槽初始化 A（配 func_08007B5C）
EC void TilePaletteManager_Unresolved_08007A30(void * self, u32 a, u32 b);
EC u32 TilePaletteManager_TilePool_AllocHandle(void * self, u32 n);
EC void TilePaletteManager_PalettePool_Construct(void * self);                       // 槽初始化 B（配 func_08007374）
EC void TilePaletteManager_PalettePool_SetReservedRange(void * self, u32 a, u32 b);
EC u32 TilePaletteManager_PalettePool_AllocHandle(void * self);

// ROM 字面值。ELF 的 .set 符号（vtable_unk_080E5A0C=0x080E4EAC、
// gUnk_08747A74=0x08746F14 等）与 CN ROM 真值不一致，会写错池字，
// 与 src/intro_scene_08000F5C.cc 同款处理：直接写字面值。
#define INTRO_VTABLE ((void *)0x080E4E4C)
#define INTRO_UNPACK ((void *)0x084CDBDC)
#define SPRB_SRC 0x084D4CC4
#define SPRC_SRC 0x08311B84

// --- 类型 -------------------------------------------------------------------
// Anim：0x20 字节。本函数只写 [0x18]/[0x1C]（func_0805E568 写其余字段）。
struct IntroAnimation
{
    /*0x00*/ u8 unk_00[0x18];
    /*0x18*/ u32 unk_18;
    /*0x1C*/ u32 unk_1C;
};

// 0x6C78 起 22 个 8 字节槽：func_0800787C/func_08007130 初始化 [0]，
// 再把 func_08007B5C/func_08007374 的返回值存进 [4]。
struct IntroSpriteSlot
{
    /*0x00*/ u32 unk_0;
    /*0x04*/ u32 unk_4;
};

// ctx = malloc(0x6D34)；本函数不碰 0x6D30。
struct IntroSceneContext
{
    /*0x0000*/ u8 unk_0000[4];
    /*0x0004*/ void * vtable;
    /*0x0008*/ u32 songA;
    /*0x000C*/ u32 songB;
    /*0x0010*/ u8 resource_scratch[0x6A00];
    /*0x6A10*/ u8 sprite_resource_main[0x30];
    /*0x6A40*/ u8 sprite_resource_secondary[0x30];
    /*0x6A70*/ u8 sprite_resource_tertiary[0x30];
    /*0x6AA0*/ IntroAnimation animations[14];
    /*0x6C60*/ u8 unk_6C60[0x0D];
    /*0x6C6D*/ u8 unk_6C6D;
    /*0x6C6E*/ u8 unk_6C6E;
    /*0x6C6F*/ u8 unk_6C6F;
    /*0x6C70*/ u32 graphics_context_a;
    /*0x6C74*/ u32 graphics_context_b;
    /*0x6C78*/ IntroSpriteSlot sprite_slots[22];
    /*0x6D28*/ u32 frame_phase;
    /*0x6D2C*/ u32 frame_timer;
};

static inline void InitGraphicsContext(u8 *p, u32 a, u32 b)
{
    TilePaletteManager_TilePool_Construct(p);
    TilePaletteManager_Unresolved_08007A30(p, a, b);
}

static inline void InitAnimation(IntroAnimation *p, void *res, u32 width)
{
    func_0805E568(p, res, width, 256);
    p->unk_18 = 0;
    p->unk_1C = 0;
}

static inline void InitSpriteSlotA(IntroSpriteSlot *p, u32 n)
{
    TilePaletteManager_TilePool_Construct(p);
    p->unk_4 = TilePaletteManager_TilePool_AllocHandle(p, n);
}

static inline void InitSpriteSlotB(IntroSpriteSlot *p)
{
    TilePaletteManager_PalettePool_Construct(p);
    p->unk_4 = TilePaletteManager_PalettePool_AllocHandle(p);
}

EC void *IntroScene_ConstructContext(void *mem) asm("func_08000914");
EC void *IntroScene_ConstructContext(void *mem)
{
    u8 *p = (u8 *)mem;
    IntroSceneContext *self = (IntroSceneContext *)p;
    u8 *main_sprite_resource, *secondary_sprite_resource, *tertiary_sprite_resource, *res;
    SceneContext_Construct(p);
    self->vtable = INTRO_VTABLE;
    SoundManager_Unresolved_08008B5C(&self->songA, 0);
    SoundManager_Unresolved_08008B5C(&self->songB, 1);
    res = self->resource_scratch;
    Unpack(INTRO_UNPACK, res);
    main_sprite_resource = self->sprite_resource_main;
    func_0805E410(main_sprite_resource, res);
    secondary_sprite_resource = self->sprite_resource_secondary;
    func_0805E410(secondary_sprite_resource, (void *)SPRB_SRC);
    tertiary_sprite_resource = self->sprite_resource_tertiary;
    func_0805E410(tertiary_sprite_resource, (void *)SPRC_SRC);

    InitAnimation(&self->animations[0], tertiary_sprite_resource, 0x160);
    InitAnimation(&self->animations[1], tertiary_sprite_resource, 0x342);
    InitAnimation(&self->animations[2], tertiary_sprite_resource, 0x788);
    InitAnimation(&self->animations[3], tertiary_sprite_resource, 0x2B2);
    InitAnimation(&self->animations[4], tertiary_sprite_resource, 0x924);
    InitAnimation(&self->animations[5], tertiary_sprite_resource, 0x730);
    InitAnimation(&self->animations[6], tertiary_sprite_resource, 0x730);
    InitAnimation(&self->animations[7], tertiary_sprite_resource, 0x91A);
    InitAnimation(&self->animations[8], main_sprite_resource, 0);
    InitAnimation(&self->animations[9], main_sprite_resource, 1);
    InitAnimation(&self->animations[10], main_sprite_resource, 2);
    InitAnimation(&self->animations[11], main_sprite_resource, 5);
    InitAnimation(&self->animations[12], main_sprite_resource, 8);
    InitAnimation(&self->animations[13], secondary_sprite_resource, 0);

    InitGraphicsContext((u8 *)&self->graphics_context_a, 0, 0x300);
    u8 *gfx = (u8 *)&self->graphics_context_b;
    TilePaletteManager_PalettePool_Construct(gfx);
    TilePaletteManager_PalettePool_SetReservedRange(gfx, 9, 7);

    InitSpriteSlotA(&self->sprite_slots[0], 4);
    InitSpriteSlotB(&self->sprite_slots[1]);
    InitSpriteSlotA(&self->sprite_slots[2], 4);
    InitSpriteSlotB(&self->sprite_slots[3]);
    InitSpriteSlotA(&self->sprite_slots[4], 4);
    InitSpriteSlotB(&self->sprite_slots[5]);
    InitSpriteSlotA(&self->sprite_slots[6], 4);
    InitSpriteSlotA(&self->sprite_slots[7], 2);
    InitSpriteSlotB(&self->sprite_slots[8]);
    InitSpriteSlotA(&self->sprite_slots[9], 2);
    InitSpriteSlotB(&self->sprite_slots[10]);
    InitSpriteSlotA(&self->sprite_slots[11], 1);
    InitSpriteSlotA(&self->sprite_slots[12], 1);
    InitSpriteSlotA(&self->sprite_slots[13], 3);
    InitSpriteSlotB(&self->sprite_slots[14]);
    InitSpriteSlotA(&self->sprite_slots[15], 5);
    InitSpriteSlotA(&self->sprite_slots[16], 5);
    InitSpriteSlotB(&self->sprite_slots[17]);
    InitSpriteSlotA(&self->sprite_slots[18], 6);
    InitSpriteSlotB(&self->sprite_slots[19]);
    InitSpriteSlotA(&self->sprite_slots[20], 2);
    InitSpriteSlotB(&self->sprite_slots[21]);

    self->frame_phase = 0;
    self->frame_timer = 0;
    self->unk_6C6D = 0;
    self->unk_6C6E = 0;
    return p;
}
