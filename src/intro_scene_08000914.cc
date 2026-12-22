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
EC void func_0800844C(void * self);                       // 基类构造：self->[4] = vtable
EC void func_08008B5C(void * self, u32 index);            // self->[0] = func_08008B2C(index)
EC void Unpack(void * src, void * dst);                   // 0x080D07E4 LZ 解压
EC void func_0805E410(void * self, void * src);           // SprRes 构造（0x30 字节）
EC void func_0805E568(void * self, void * res, u32 w, u32 h); // Anim 初始化（0x20 字节）
EC void func_0800787C(void * self);                       // 槽初始化 A（配 func_08007B5C）
EC void func_08007A30(void * self, u32 a, u32 b);
EC u32 func_08007B5C(void * self, u32 n);
EC void func_08007130(void * self);                       // 槽初始化 B（配 func_08007374）
EC void func_080071C4(void * self, u32 a, u32 b);
EC u32 func_08007374(void * self);

// ROM 字面值。ELF 的 .set 符号（vtable_unk_080E5A0C=0x080E4EAC、
// gUnk_08747A74=0x08746F14 等）与 CN ROM 真值不一致，会写错池字，
// 与 src/intro_scene_08000F5C.cc 同款处理：直接写字面值。
#define INTRO_VTABLE ((void *)0x080E4E4C)
#define INTRO_UNPACK ((void *)0x084CDBDC)
#define SPRB_SRC 0x084D4CC4
#define SPRC_SRC 0x08311B84

// --- 类型 -------------------------------------------------------------------
// Anim：0x20 字节。本函数只写 [0x18]/[0x1C]（func_0805E568 写其余字段）。
struct Anim
{
    /*0x00*/ u8 unk_00[0x18];
    /*0x18*/ u32 unk_18;
    /*0x1C*/ u32 unk_1C;
};

// 0x6C78 起 22 个 8 字节槽：func_0800787C/func_08007130 初始化 [0]，
// 再把 func_08007B5C/func_08007374 的返回值存进 [4]。
struct SpriteSlot
{
    /*0x00*/ u32 unk_0;
    /*0x04*/ u32 unk_4;
};

// ctx = malloc(0x6D34)；本函数不碰 0x6D30。
struct IntroCtx
{
    /*0x0000*/ u8 unk_0000[4];
    /*0x0004*/ void * vtable;
    /*0x0008*/ u32 songA;
    /*0x000C*/ u32 songB;
    /*0x0010*/ u8 res[0x6A00];
    /*0x6A10*/ u8 sprA[0x30];
    /*0x6A40*/ u8 sprB[0x30];
    /*0x6A70*/ u8 sprC[0x30];
    /*0x6AA0*/ Anim anims[14];
    /*0x6C60*/ u8 unk_6C60[0x0D];
    /*0x6C6D*/ u8 unk_6C6D;
    /*0x6C6E*/ u8 unk_6C6E;
    /*0x6C6F*/ u8 unk_6C6F;
    /*0x6C70*/ u32 gfxCtxA;
    /*0x6C74*/ u32 gfxCtxB;
    /*0x6C78*/ SpriteSlot slots[22];
    /*0x6D28*/ u32 unk_6D28;
    /*0x6D2C*/ u32 unk_6D2C;
};

static inline void InitGfx(u8 *p, u32 a, u32 b)
{
    func_0800787C(p);
    func_08007A30(p, a, b);
}

static inline void InitAnim(Anim *p, void *res, u32 width)
{
    func_0805E568(p, res, width, 256);
    p->unk_18 = 0;
    p->unk_1C = 0;
}

static inline void InitSlotA(SpriteSlot *p, u32 n)
{
    func_0800787C(p);
    p->unk_4 = func_08007B5C(p, n);
}

static inline void InitSlotB(SpriteSlot *p)
{
    func_08007130(p);
    p->unk_4 = func_08007374(p);
}

EC void *func_08000914(void *mem)
{
    u8 *p = (u8 *)mem;
    IntroCtx *self = (IntroCtx *)p;
    u8 *sprA, *sprB, *sprC, *res;
    func_0800844C(p);
    self->vtable = INTRO_VTABLE;
    func_08008B5C(&self->songA, 0);
    func_08008B5C(&self->songB, 1);
    res = self->res;
    Unpack(INTRO_UNPACK, res);
    sprA = self->sprA;
    func_0805E410(sprA, res);
    sprB = self->sprB;
    func_0805E410(sprB, (void *)SPRB_SRC);
    sprC = self->sprC;
    func_0805E410(sprC, (void *)SPRC_SRC);

    InitAnim(&self->anims[0], sprC, 0x160);
    InitAnim(&self->anims[1], sprC, 0x342);
    InitAnim(&self->anims[2], sprC, 0x788);
    InitAnim(&self->anims[3], sprC, 0x2B2);
    InitAnim(&self->anims[4], sprC, 0x924);
    InitAnim(&self->anims[5], sprC, 0x730);
    InitAnim(&self->anims[6], sprC, 0x730);
    InitAnim(&self->anims[7], sprC, 0x91A);
    InitAnim(&self->anims[8], sprA, 0);
    InitAnim(&self->anims[9], sprA, 1);
    InitAnim(&self->anims[10], sprA, 2);
    InitAnim(&self->anims[11], sprA, 5);
    InitAnim(&self->anims[12], sprA, 8);
    InitAnim(&self->anims[13], sprB, 0);

    InitGfx((u8 *)&self->gfxCtxA, 0, 0x300);
    u8 *gfx = (u8 *)&self->gfxCtxB;
    func_08007130(gfx);
    func_080071C4(gfx, 9, 7);

    InitSlotA(&self->slots[0], 4);
    InitSlotB(&self->slots[1]);
    InitSlotA(&self->slots[2], 4);
    InitSlotB(&self->slots[3]);
    InitSlotA(&self->slots[4], 4);
    InitSlotB(&self->slots[5]);
    InitSlotA(&self->slots[6], 4);
    InitSlotA(&self->slots[7], 2);
    InitSlotB(&self->slots[8]);
    InitSlotA(&self->slots[9], 2);
    InitSlotB(&self->slots[10]);
    InitSlotA(&self->slots[11], 1);
    InitSlotA(&self->slots[12], 1);
    InitSlotA(&self->slots[13], 3);
    InitSlotB(&self->slots[14]);
    InitSlotA(&self->slots[15], 5);
    InitSlotA(&self->slots[16], 5);
    InitSlotB(&self->slots[17]);
    InitSlotA(&self->slots[18], 6);
    InitSlotB(&self->slots[19]);
    InitSlotA(&self->slots[20], 2);
    InitSlotB(&self->slots[21]);

    self->unk_6D28 = 0;
    self->unk_6D2C = 0;
    self->unk_6C6D = 0;
    self->unk_6C6E = 0;
    return p;
}
