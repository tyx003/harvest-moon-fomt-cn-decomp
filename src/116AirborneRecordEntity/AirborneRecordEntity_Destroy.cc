#define AirborneRecordEntity_Destroy func_08037E2C
#include "prelude.h"
#include "entity.hh"
#include "unknown_types.hh"

// 0x08037E2C  84 bytes -- destructor (class with vtable 0x080E67F4)
EC Location func_0801FC28(void * self) asm("GetLocation__C7AEntity");   // AEntity::GetLocation

struct Unk_08037E2C
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ UnknownEntityThing * unk_10;
    /* +14 */ void * vtable;
    /* +18 */ Location * unk_18;
};

EC void AirborneRecordEntity_Destroy(Unk_08037E2C * self, u32 flags)
{
    self->vtable = (void *)0x080E67F4;

    *self->unk_18 = func_0801FC28(self);

    self->vtable = (void *)0x080E5690;

    if (self->unk_10 != nullptr)
        delete self->unk_10;

    if (flags & 1)
        operator delete(self);
}

