#include "prelude.h"

#define FieldActorFactoryAndAnimation_CreateVtable69A8 func_0803A52C
#define FieldActorFactoryAndAnimation_GetPlaybackField40 func_0803A598
#define FieldActorFactoryAndAnimation_SetPlaybackField40 func_0803A5A0
#define FieldActorFactoryAndAnimation_WillAnimationEndOnNextTick func_0803A5A8
#define FieldActorFactoryAndAnimation_HasNonzeroPlaybackFields func_0803A5B4
#define FieldActorFactoryAndAnimation_TickAnimation func_0803A5D4
#define FieldActorFactoryAndAnimation_SetSpriteId func_0803A604
#define FieldActorFactoryAndAnimation_GetOwner func_0803A634

// CN 0x0803A52C锛?68 瀛楄妭锛夆€斺€?8 涓嚱鏁帮細
//   0x0803A52C 鏋勯€犲伐鍘傦紙new(0x20) + 閫夐」浣嶅煙鍖?+ 4 娆¤祴鍊硷級
//   0x0803A598 getter锛歴ub->unk_10
//   0x0803A5A0 setter锛歴ub->unk_10 = arg
//   0x0803A5A8 func_0805E5D8(sub)
//   0x0803A5B4 bool锛歴ub->unk_0E ? sub->unk_10 != 0 : 0
//   0x0803A5D4 unk_47 / unk_44 鏇存柊
//   0x0803A604 鐘舵€佸垏鎹紙unk_04 鍙樺寲鏃堕噸缃?44/46/47锛?//   0x0803A634 鍙?self->unk_00
//
// 娉ㄦ剰锛?0x30 澶勭殑瀛愬璞℃寜"鏄惧紡鎸囬拡"璁块棶锛圲nkSub * s = (UnkSub *)((char *)self + 0x30)锛夛紝
// 鍥犱负 ROM 閲?getter/setter 閮芥槸 `adds r0,#48` 鍚庡啀鍙?+0x10 鈥斺€?鎴愬憳鍐呰仈浼氳鎶樺彔鎴?+0x40銆?
struct UnkOpts_0803A52C
{
    union
    {
        struct
        {
            u16 unk_00 : 10;
            u16 unk_0A : 6;
            u16 unk_10 : 10;
            u16 unk_1A : 6;
            u16 unk_20 : 10;
            u16 : 6;
        } f;
        u16 raw[3];
    } u;
};

struct UnkSub_0803A52C
{
    STRUCT_PAD(0x00, 0x0E);
    /* +0E */ u16 unk_0E;
    /* +10 */ i16 unk_10;
};

struct Unk_0803A52C
{
    /* +00 */ u32 unk_00;
    /* +04 */ u16 unk_04;
    STRUCT_PAD(0x06, 0x14);
    /* +14 */ void * vtable;
    /* +18 */ u32 unk_18;
    /* +1C */ u8 unk_1C;
    STRUCT_PAD(0x1D, 0x44);
    /* +44 */ u8 unk_44;
    /* +45 */ u8 unk_45;
    /* +46 */ u8 unk_46;
    /* +47 */ u8 unk_47;
};

EC void * __builtin_new(u32 size);
EC void func_0801FB0C(void * obj, void * self, void * opts);
EC u32 func_0805E5D8(void * p);
EC i32 func_0805E634(void * p);
EC void func_0805E5A4(void * p);

EC Unk_0803A52C * FieldActorFactoryAndAnimation_CreateVtable69A8(void * self, void * arg)
{
    Unk_0803A52C * p = (Unk_0803A52C *)__builtin_new(0x20);

    UnkOpts_0803A52C opts;
    UnkOpts_0803A52C * o = &opts;

    o->u.f.unk_00 = 0;
    o->u.f.unk_0A = 0;
    o->u.f.unk_10 = 0;
    o->u.f.unk_1A = 0;
    o->u.f.unk_20 = 0;

    func_0801FB0C(p, self, &opts);

    p->vtable = (void *)0x080E69A8;
    p->unk_18 = (u32)arg;
    p->unk_1C = 1;

    return p;
}

// 0x0803A598
EC i16 FieldActorFactoryAndAnimation_GetPlaybackField40(Unk_0803A52C * self)
{
    UnkSub_0803A52C * sub = (UnkSub_0803A52C *)((char *)self + 0x30);

    return sub->unk_10;
}

// 0x0803A5A0
EC void FieldActorFactoryAndAnimation_SetPlaybackField40(Unk_0803A52C * self, i16 value)
{
    UnkSub_0803A52C * sub = (UnkSub_0803A52C *)((char *)self + 0x30);

    sub->unk_10 = value;
}

// 0x0803A5A8
EC u32 FieldActorFactoryAndAnimation_WillAnimationEndOnNextTick(Unk_0803A52C * self)
{
    return func_0805E5D8((char *)self + 0x30);
}

// 0x0803A5B4
EC u32 FieldActorFactoryAndAnimation_HasNonzeroPlaybackFields(Unk_0803A52C * self)
{
    UnkSub_0803A52C * sub = (UnkSub_0803A52C *)((char *)self + 0x30);
    u32 result = 0;

    if (sub->unk_0E != 0)
    {
        i16 v = sub->unk_10;

        result = (v != 0);
    }

    return result;
}

// 0x0803A5D4
EC void FieldActorFactoryAndAnimation_TickAnimation(Unk_0803A52C * self)
{
    if (self->unk_47 == 0)
    {
        if ((func_0805E634((char *)self + 0x30) << 30) < 0)
            self->unk_44 = 1;
    }
    else
    {
        self->unk_47 = 0;
    }
}

// 0x0803A604
EC void FieldActorFactoryAndAnimation_SetSpriteId(Unk_0803A52C * self, u32 value)
{
    if (self->unk_04 == value)
        return;

    func_0805E5A4((char *)self + 0x30);

    self->unk_44 = 1;
    self->unk_46 = 0;
    self->unk_47 = 1;
    self->unk_04 = value;
}

// 0x0803A634
EC u32 FieldActorFactoryAndAnimation_GetOwner(Unk_0803A52C * self)
{
    return self->unk_00;
}




