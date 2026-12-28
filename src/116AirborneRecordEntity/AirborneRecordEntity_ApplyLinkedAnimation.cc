#define AirborneRecordEntity_ApplyLinkedAnimation func_0803812C
#include "prelude.h"
#include "entity.hh"

EC void func_0805E5A4(void * animator, u32 anim);

struct Unk_0803812C
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ SmartPtr<UnknownEntityThing> unk_10;
    STRUCT_PAD(0x14, 0x28);
    /* +28 */ u16 unk_28;
};

EC void AirborneRecordEntity_ApplyLinkedAnimation(Unk_0803812C * self, u32 anim, u32 facing)
{
    u32 v = 21;

    switch (anim)
    {
    case 0x338:
        break;
    case 0x33C:
        v = 25;
        break;
    case 0x340:
        v = 29;
        break;
    case 0x344:
        v = 33;
        break;
    case 0x348:
        v = 37;
        break;
    case 0x34C:
        v = 41;
        break;
    case 0x375:
        v = 45;
        break;
    }

    u32 value = v + facing;
    u32 saved = value;

    if (value != self->unk_28)
    {
        UnknownEntityThing * ptr = self->unk_10.Get();

        if (ptr != nullptr)
        {
            func_0805E5A4(&ptr->sprite_animator, value);
            ptr->unk_44 = 1;
            ptr->unk_46 = 0;
            ptr->unk_47 = 1;
        }

        self->unk_28 = saved;
    }
}
