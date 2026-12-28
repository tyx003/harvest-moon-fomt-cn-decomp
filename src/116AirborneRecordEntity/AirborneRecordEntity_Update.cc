#define AirborneRecordEntity_Update func_08038094
#include "prelude.h"
#include "entity.hh"

// 0x08038094  32 bytes -- release child + base update
EC void func_08037EA4(void * self);

struct Unk_08038094
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ SmartPtr<UnknownEntityThing> unk_10;
};

EC void AirborneRecordEntity_Update(Unk_08038094 * self)
{
    if (self->unk_10.Get() != nullptr)
        self->unk_10->vfunc_0C();

    func_08037EA4(self);
}
