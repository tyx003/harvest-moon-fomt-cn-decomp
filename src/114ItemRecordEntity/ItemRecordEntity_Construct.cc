#define ItemRecordEntity_Construct func_08037BAC
#include "prelude.h"
#include "entity.hh"
#include "unknown_types.hh"

// 0x08037BAC  48 bytes -- ctor (class with vtable 0x080E683C)
EC void func_0800FFC0(void * dst, void * src);          // Actor / Location copy helper
EC void func_0801FB0C(void * self, GameObject * go, Location const & loc) asm("__7AEntityP10GameObjectRC8Location");

struct Unk_08037BAC
{
    STRUCT_PAD(0x00, 0x14);
    /* +14 */ void * vtable;
    /* +18 */ void * unk_18;
};

EC void * ItemRecordEntity_Construct(Unk_08037BAC * self, GameObject * game_object, void * arg)
{
    Location loc;
    func_0800FFC0(&loc, arg);

    func_0801FB0C(self, game_object, loc);

    self->vtable = (void *)0x080E683C;
    self->unk_18 = arg;

    return self;
}
