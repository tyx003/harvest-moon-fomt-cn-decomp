#define AirborneRecordEntity_ResetLinkedPose func_08038290
#include "prelude.h"
#include "entity.hh"

// 0x08038290  64 bytes
EC void func_0805E5A4(void * animator, u32 anim);

struct Unk_08038290
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ SmartPtr<UnknownEntityThing> unk_10;
    STRUCT_PAD(0x14, 0x26);
    /* +26 */ u8 unk_26;
    STRUCT_PAD(0x27, 0x28);
    /* +28 */ u16 unk_28;
};

EC void AirborneRecordEntity_ResetLinkedPose(Unk_08038290 * self)
{
    if (self->unk_28 != 0x31)
    {
        UnknownEntityThing * ptr = self->unk_10.Get();

        if (ptr != nullptr)
        {
            func_0805E5A4(&ptr->sprite_animator, 0x31);
            ptr->unk_44 = 1;
            ptr->unk_46 = 0;
            ptr->unk_47 = 1;
        }

        self->unk_28 = 0x31;
    }

    self->unk_26 = 0;
}
