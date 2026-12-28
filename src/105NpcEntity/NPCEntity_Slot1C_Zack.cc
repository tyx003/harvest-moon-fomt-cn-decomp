// Zack | NPC slot 0x1C
#include "prelude.h"

#define NpcEntitySlot1C_Construct func_080368E0

EC void func_08034A80(void * self, void * game_object, void * npc, u32 arg_3,
                      void const * arg_4, u32 anim_id, u32 arg_6, u32 arg_7);

// 0x080368E0: constructor of an ANpcEntity subclass (vtable stored at +0x14).
EC void * NpcEntitySlot1C_Construct(void * self, void * game_object, void * npc, u32 kind)
{
    func_08034A80(self, game_object, npc, kind, (void const *)0x080F261C, 0x318, 0x318 + 4, 0x3E5);

    *(void **)((char *)self + 0x14) = (void *)0x080E5ED8;

    return self;
}

#define NpcEntitySlot1C_CreateSpriteController func_08036914

EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * owner, u32 a, u32 b, u32 c, u32 d, u32 e,
                        bool f);

// 0x08036914: allocate (0x8C bytes) and construct through func_08032250.
EC void * NpcEntitySlot1C_CreateSpriteController(void * self)
{
    return func_08032250(__builtin_new(0x8C), self, 4, 0x1B, 1, 2, 0, false);
}

#define NpcEntitySlot1C_Update func_08036944

EC void func_08034C48(void * self, u32 arg);

// 0x08036944: position trigger, calls vtable slot +0x114 at (244,171) on map 2.
EC void NpcEntitySlot1C_Update(void * self, u32 arg)
{
    i32 x = *(i16 *)((char *)self + 0x0A);
    i32 y = *(i16 *)((char *)self + 0x0E);

    func_08034C48(self, arg);

    if (*(u16 *)((char *)self + 4) != 2)
        return;
    if (x == 244 && y == 171)
        return;

    i32 x2 = *(i16 *)((char *)self + 0x0A);
    i32 y2 = *(i16 *)((char *)self + 0x0E);

    if (x2 == 244 && y2 == 171)
        ((void (*)(void *)) * (void **)((char *)*(void **)*(void **)self + 0x114))(((void **)self)[0]);
}

#define NpcEntitySlot1C_UpdateSchedule func_0803698C

EC void func_08034C94(void * self, i32 arg);

// 0x0803698C: position trigger, guarded by "update stage > 1".
EC void NpcEntitySlot1C_UpdateSchedule(void * self, i32 arg)
{
    i32 x = *(i16 *)((char *)self + 0x0A);
    i32 y = *(i16 *)((char *)self + 0x0E);

    func_08034C94(self, arg);

    if (arg <= 1)
        return;
    if (*(u16 *)((char *)self + 4) != 2)
        return;
    if (x == 244 && y == 171)
        return;

    i32 x2 = *(i16 *)((char *)self + 0x0A);
    i32 y2 = *(i16 *)((char *)self + 0x0E);

    if (x2 == 244 && y2 == 171)
        ((void (*)(void *)) * (void **)((char *)*(void **)*(void **)self + 0x114))(((void **)self)[0]);
}

// # NpcEntitySlot1C
//
// ANpcEntity subclass for field factory slot `0x1C`. The original class name and character identity remain unconfirmed.
//
// | Address | Function | Evidence |
// |---|---|---|
// | `0x080368E0` | `NpcEntitySlot1C_Construct` | calls ANpcEntity with schedule 0x080F261C and installs vtable 0x080E5ED8 |
// | `0x08036914` | `NpcEntitySlot1C_CreateSpriteController` | vtable slot 0x30 creates a 0x8C-byte controller with option 2 |
// | `0x08036944` | `NpcEntitySlot1C_Update` | calls base update and notifies the scene upon newly reaching tile coordinates 244 and 171 on map 2 |
// | `0x0803698C` | `NpcEntitySlot1C_UpdateSchedule` | calls base schedule and for modes above one notifies the scene upon newly reaching coordinates 244 and 171 on map 2 |
