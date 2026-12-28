#define AirborneRecordSpriteController_Construct func_080382D0
#include "prelude.h"

// 0x080382D0  68 bytes -- ctor (class with vtable 0x080E6828)
EC void func_080A4438(void * sub, u32 arg1, u32 arg2, void * arg3, u32 a, u32 b, bool c);

struct Unk_080382D0_arg
{
    /* +00 */ void * unk_00;
    STRUCT_PAD(0x04, 0x28);
    /* +28 */ u16 unk_28;
};

struct UnkSub_080382D0
{
    STRUCT_PAD(0x00, 0x24);
    /* +24 */ void * vtable;
};

struct Unk_080382D0
{
    /* +00 */ void * unk_00;
    /* +04 */ void * vtable;
    /* +08 */ UnkSub_080382D0 unk_08;
};

EC void * AirborneRecordSpriteController_Construct(Unk_080382D0 * self, Unk_080382D0_arg * arg)
{
    self->unk_00 = arg;
    self->vtable = (void *)0x080E6828;

    u32 value = ((u32 (*)(void *))(*(void ***)arg->unk_00)[100 / 4])(arg->unk_00);
    void * obj = arg->unk_00;

    func_080A4438(&self->unk_08, value, arg->unk_28, obj, 2, 7, false);

    return self;
}

