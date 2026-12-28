// Gotz | NPC slot 0x1B
#include "prelude.h"

#define NpcEntitySlot1B_Construct func_0803680C

EC void func_08034A80(void * self, void * game_object, void * npc, u32 arg_3,
                      void const * arg_4, u32 anim_id, u32 arg_6, u32 arg_7);

// 0x0803680C: constructor of an ANpcEntity subclass (vtable stored at +0x14).
EC void * NpcEntitySlot1B_Construct(void * self, void * game_object, void * npc, u32 kind)
{
    func_08034A80(self, game_object, npc, kind, (void const *)0x080F739C, 0x9D3, 0x9D3 + 4, 0x404);

    *(void **)((char *)self + 0x14) = (void *)0x080E5F18;

    return self;
}

#define NpcEntitySlot1B_RefreshAnimationIds func_08036848

EC void func_0803569C(void * self, u32 value);
EC void func_080356D4(void * self, u32 value);

// 0x08036848: pick the animation pair by map (7/17/29/37 use the second pair).
EC void NpcEntitySlot1B_RefreshAnimationIds(void * self)
{
    u32 a = 0x9D3;
    u32 b = 0x9D7;
    u16 map = *(u16 *)((char *)self + 4);

    switch (map)
    {
    case 7:
    case 17:
    case 29:
    case 37:
        a = 0x9DF;
        b = 0x9E3;
        break;
    }

    func_0803569C(self, a);
    func_080356D4(self, b);
}

#define NpcEntitySlot1B_UpdateSchedule func_08036894

EC void func_08034C94(void * self, i32 arg);

// 0x08036894: vfunc override; forwards the extra argument, runs the update when > 1.
EC void NpcEntitySlot1B_UpdateSchedule(void * self, i32 arg)
{
    func_08034C94(self, arg);

    if (arg > 1)
        NpcEntitySlot1B_RefreshAnimationIds(self);
}

#define NpcEntitySlot1B_CreateSpriteController func_080368B0

EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * owner, u32 a, u32 b, u32 c, u32 d, u32 e,
                        bool f);

// 0x080368B0: run the update once, then allocate (0x8C bytes) and construct.
EC void * NpcEntitySlot1B_CreateSpriteController(void * self)
{
    NpcEntitySlot1B_RefreshAnimationIds(self);

    return func_08032250(__builtin_new(0x8C), self, 5, 0x1B, 1, 0, 0, false);
}

// # NpcEntitySlot1B
//
// Derived ANpcEntity for field slot `0x1B`. The character identity and original class name remain unconfirmed.
//
// | Address | Function | Evidence |
// |---|---|---|
// | `0x0803680C` | `NpcEntitySlot1B_Construct` | constructs field slot 0x1B with schedule 0x080F739C and installs vtable 0x080E5F18 |
// | `0x08036848` | `NpcEntitySlot1B_RefreshAnimationIds` | selects alternate animation IDs on maps 7 or 17 or 29 or 37 |
// | `0x08036894` | `NpcEntitySlot1B_UpdateSchedule` | vtable slot 0x3C applies base schedule then refreshes animation IDs for mode greater than one |
// | `0x080368B0` | `NpcEntitySlot1B_CreateSpriteController` | vtable slot 0x30 constructs a 0x8C-byte sprite controller after refreshing animation IDs |
