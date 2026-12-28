#define AirborneRecordSpriteController_Update func_08038314
#include "prelude.h"
#include "unknown_types.hh"

// 0x08038314  48 bytes
EC u32 func_0805E634(void * animator);

EC void AirborneRecordSpriteController_Update(UnknownEntityThing * self)
{
    if (self->unk_47 == 0)
    {
        if ((i32)(func_0805E634(&self->sprite_animator) << 30) < 0)
            self->unk_44 = 1;
    }
    else
    {
        self->unk_47 = 0;
    }
}
