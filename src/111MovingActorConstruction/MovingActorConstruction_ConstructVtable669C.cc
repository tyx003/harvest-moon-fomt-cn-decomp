#define MovingActorConstruction_ConstructVtable669C func_08037974
#include "prelude.h"

// 0x08037974 (40 bytes)
//
// 0x0803794C with the 0x379 tag / 12 sub-id and the 0x080E669C vtable.

EC void * func_08036D9C(void * self, void * game_object, void * actor, u32 arg,
                        u32 unk_3C);

EC void * MovingActorConstruction_ConstructVtable669C(void * self, void * a1, void * a2)
{
    func_08036D9C(self, a1, a2, 0x379, 12);
    *(void **)((char *)self + 0x14) = (void *)0x080E669C;

    return self;
}
