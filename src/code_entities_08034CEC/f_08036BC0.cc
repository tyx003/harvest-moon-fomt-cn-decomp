#include "prelude.h"

EC void func_08034A80(void * self, void * game_object, void * npc, u32 arg_3,
                      void const * arg_4, u32 anim_id, u32 arg_6, u32 arg_7);

// 0x08036BC0: constructor of an ANpcEntity subclass (vtable stored at +0x14).
EC void * func_08036BC0(void * self, void * game_object, void * npc, u32 kind)
{
    func_08034A80(self, game_object, npc, kind, (void const *)0x080F221C, 0x267, 0x267 + 8, 0x3E3);

    *(void **)((char *)self + 0x14) = (void *)0x080E5D58;
    *(u16 *)((char *)self + 0x48) = 0;

    return self;
}