#define MovingActorConstruction_ConstructVtable6658 func_0803794C
#include "prelude.h"

// 0x0803794C (40 bytes)
//
// Same constructor pattern as 0x080378DC but for an already allocated object:
// the (game_object, actor) pair is simply forwarded.

EC void * func_08036D9C(void * self, void * game_object, void * actor, u32 arg,
                        u32 unk_3C);

EC void * MovingActorConstruction_ConstructVtable6658(void * self, void * a1, void * a2)
{
    func_08036D9C(self, a1, a2, 0x207, 10);
    *(void **)((char *)self + 0x14) = (void *)0x080E6658;

    return self;
}
