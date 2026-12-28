#define ItemRecordSpriteController_Construct func_08037C84
#include "prelude.h"

// 0x08037C84  112 bytes -- ctor (class with vtable 0x080E6870)
EC void func_080A4178(void * sub, void * obj, u32 a, u32 b);

struct UnkPair_08037C84
{
    /* +00 */ void * ptr;
    /* +04 */ u32 unk_04;
};

struct UnkSub_08037C84
{
    STRUCT_PAD(0x00, 0x24);
    /* +24 */ void * vtable;
};

struct UnkOther_08037C84
{
    static void *operator new(unsigned long, void *p) { return p; }
    STRUCT_PAD(0x00, 0x20);
};

struct Unk_08037C84
{
    /* +00 */ void * unk_00;
    /* +04 */ void * vtable;
    /* +08 */ UnkSub_08037C84 unk_08;
    /* +30 */ UnkOther_08037C84 unk_30;
    /* +50 */ u8 unk_50;
    STRUCT_PAD(0x51, 0x54);
    /* +54 */ u8 unk_54;
};

typedef UnkPair_08037C84 (*FnGetPair_08037C84)(void *, u32);
typedef UnkOther_08037C84 (*FnSet_08037C84)(void *, u16);

EC void * ItemRecordSpriteController_Construct(Unk_08037C84 * self, void * arg)
{
    self->unk_00 = arg;
    self->vtable = (void *)0x080E6870;

    u32 sprite = ((u32 (*)(void *))(*(void ***)*(void **)arg)[100 / 4])(*(void **)arg);

    void * obj = *(void **)arg;
    UnkSub_08037C84 * sub = &self->unk_08;
    func_080A4178(sub, obj, 2, 8);
    sub->vtable = (void *)0x080E546C;

    UnkOther_08037C84 * other = &self->unk_30;

    void ** vtable = *(void ***)sprite;
    UnkPair_08037C84 pair = ((FnGetPair_08037C84)vtable[12 / 4])((void *)sprite, 0x35);

    // The virtual call constructs its return value directly in the destination.
    new (other) UnkOther_08037C84(((FnSet_08037C84)vtable[16 / 4])((void *)sprite, *(u16 *)pair.ptr));

    self->unk_50 = 1;
    self->unk_54 = 0;

    return self;
}
