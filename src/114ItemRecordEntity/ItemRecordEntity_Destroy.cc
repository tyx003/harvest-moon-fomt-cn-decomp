#define ItemRecordEntity_Destroy func_08037BDC
#include "prelude.h"
#include "entity.hh"
#include "unknown_types.hh"

// 0x08037BDC  84 bytes -- destructor (class with vtable 0x080E683C)
EC Location func_0801FC28(void * self) asm("GetLocation__C7AEntity");   // AEntity::GetLocation

struct LocationSink
{
    STRUCT_PAD(0x00, 0x24);
    /* +24 */ Location location;

    void SetLocation(Location const & loc) asm("func_0800FFF4");
};

struct Unk_08037BDC
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ UnknownEntityThing * unk_10;
    /* +14 */ void * vtable;
    /* +18 */ LocationSink * unk_18;
};

EC void ItemRecordEntity_Destroy(Unk_08037BDC * self, u32 flags)
{
    self->vtable = (void *)0x080E683C;

    self->unk_18->SetLocation(func_0801FC28(self));

    self->vtable = (void *)0x080E5690;

    if (self->unk_10 != nullptr)
        delete self->unk_10;

    if (flags & 1)
        operator delete(self);
}

