#define EggSpriteController_Construct func_08037A9C
#define EggSpriteController_NoOpHook func_08037B04
#include "prelude.h"

// 0x08037A9C  108 bytes -- ctor (class with vtable 0x080E68B8)
// + empty vfunc at 0x08037B04 (4 bytes, the last two are alignment padding)
EC void func_080A4178(void * sub, void * obj, u32 a, u32 b);

struct UnkPair_08037A9C
{
    /* +00 */ void * ptr;
    /* +04 */ u32 unk_04;
};

struct UnkSub_08037A9C
{
    STRUCT_PAD(0x00, 0x24);
    /* +24 */ void * vtable;
};

struct UnkOther_08037A9C
{
    static void *operator new(unsigned long, void *p) { return p; }
    STRUCT_PAD(0x00, 0x20);
};

struct Unk_08037A9C
{
    /* +00 */ void * unk_00;
    /* +04 */ void * vtable;
    /* +08 */ UnkSub_08037A9C unk_08;
    /* +30 */ UnkOther_08037A9C unk_30;
    /* +50 */ u8 unk_50;
};

typedef UnkPair_08037A9C (*FnGetPair_08037A9C)(void *, u32);
typedef UnkOther_08037A9C (*FnSet_08037A9C)(void *, u16);

EC void * EggSpriteController_Construct(Unk_08037A9C * self, void * arg)
{
    self->unk_00 = arg;
    self->vtable = (void *)0x080E68B8;

    u32 sprite = ((u32 (*)(void *))(*(void ***)*(void **)arg)[100 / 4])(*(void **)arg);

    void * obj = *(void **)arg;
    UnkSub_08037A9C * sub = &self->unk_08;
    func_080A4178(sub, obj, 2, 10);
    sub->vtable = (void *)0x080E546C;

    UnkOther_08037A9C * other = &self->unk_30;

    void ** vtable = *(void ***)sprite;
    UnkPair_08037A9C pair = ((FnGetPair_08037A9C)vtable[12 / 4])((void *)sprite, 0x7D);

    // The virtual call constructs its return value directly in the destination.
    new (other) UnkOther_08037A9C(((FnSet_08037A9C)vtable[16 / 4])((void *)sprite, *(u16 *)pair.ptr));

    self->unk_50 = 1;

    return self;
}

// 0x08037B04 -- empty virtual function (slot 3 of vtable 0x080E68B8)
EC void EggSpriteController_NoOpHook(void) {}
