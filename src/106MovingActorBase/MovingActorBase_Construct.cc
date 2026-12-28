#define MovingActorBase_Construct func_08036D9C
#include "prelude.h"

EC void * func_08031E70(void * self, void * game_object, void * location, u32 a2,
                      u32 a3);

// 0x08036D9C: constructor of a direct AActorEntity subclass.
EC void * MovingActorBase_Construct(void * self, void * game_object, void * actor, u32 arg,
                        u32 unk_3C)
{
    func_08031E70(self, game_object, actor, 2, arg);

    *(void **)((char *)self + 0x14) = (void *)0x080E6768;
    *(void **)((char *)self + 0x30) = actor;

    u16 * p = (u16 *)((char *)self + 0x34);
    p[0] = 0;
    p[1] = 0;
    p[2] = 0;
    p[3] = 0;
    *(u16 *)((char *)self + 0x3C) = unk_3C;
    *(u16 *)((char *)self + 0x3E) = 0;
    u8 * q = (u8 *)p + 12;
    *q = 1;

    return self;
}