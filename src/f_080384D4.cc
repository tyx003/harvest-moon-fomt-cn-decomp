#include "prelude.h"
#include "entity.hh"
#include "unknown_types.hh"

// 0x080384D4  96 bytes -- ctor (class with vtable 0x080E67C0)
EC void func_0801FB0C(void * self, GameObject * go, Location const & loc) asm("__7AEntityP10GameObjectRC8Location");

struct Unk_080384D4
{
    STRUCT_PAD(0x00, 0x14);
    /* +14 */ void * vtable;
    /* +18 */ void * unk_18;
};

EC void * func_080384D4(Unk_080384D4 * self, GameObject * game_object, void * arg)
{
    func_0801FB0C(self, game_object, Location(8, 0, 0));

    self->vtable = (void *)0x080E67C0;
    self->unk_18 = arg;

    return self;
}
