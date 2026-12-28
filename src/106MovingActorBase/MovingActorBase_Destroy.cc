#define MovingActorBase_Destroy func_08036DDC
#include "prelude.h"

#include "entity_actor.hh"
#include "unknown_types.hh"

// 0x08036DDC: deleting destructor (derived vtable, location write-back, base
// vtable, release the +0x10 smart pointer, then optional operator delete).
EC void MovingActorBase_Destroy(void * self, u32 arg)
{
    *(void **)((char *)self + 0x14) = (void *)0x080E6768;

    AActorEntity * e = (AActorEntity *)self;
    Actor * actor = (Actor *)*(void **)((char *)self + 0x30);
    actor->location = e->GetLocation();

    *(void **)((char *)self + 0x14) = (void *)0x080E5690;

    UnknownEntityThing * thing = *(UnknownEntityThing **)((char *)self + 0x10);
    if (thing != nullptr)
        delete thing;

    if (arg & 1)
        operator delete(self);
}