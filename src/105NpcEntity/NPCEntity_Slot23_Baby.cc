// Baby | NPC slot 0x23
#include "npc_entity_common.hh"
#include "cn_tables.h"

#define NpcEntitySlot23_Construct func_08036BC0
#define NpcEntitySlot23_RefreshAnimationIds func_08036C04
#define NpcEntitySlot23_UpdateSchedule func_08036C84
#define NpcEntitySlot23_CreateSpriteController func_08036CA0
#define NpcEntitySlot23_TickIdleAnimation func_08036CFC
#define NpcEntitySlot23_GetSelectorContext func_08036D98

struct BabyActorView
{
    STRUCT_PAD(0x00, 0x10);
    /* +10 */ void * controller;
    STRUCT_PAD(0x14, 0x34);
    /* +34 */ u8 * schedule_context;
    STRUCT_PAD(0x38, 0x48);
    /* +48 */ u16 idleFrames;
};

EC void * NpcEntitySlot23_Construct(void * self, void * game_object, void * npc, u32 kind)
{
    func_08034A80(self, game_object, npc, kind, (void const *)0x080F221C, 0x267, 0x267 + 8, 0x3E3);

    *(void **)((char *)self + 0x14) = (void *)0x080E5D58;
    ((BabyActorView *)self)->idleFrames = 0;

    return self;
}

EC i32 func_0809FDBC(i32);

EC bool func_0809E518(i32);
EC bool func_08035874(void *);
EC void func_0803569C(void *, i32);
EC void func_080356D4(void *, i32);
// Preserve the aggregate argument for the original Thumb register allocation.
typedef struct { u8 bytes[3]; u8 last; } __attribute__((aligned(4))) PayloadArg;
EC u32 func_0809E510(...);

EC void NpcEntitySlot23_RefreshAnimationIds(BabyActorView * self)
{
    i32 child;
    i32 standing;
    i32 walking;

    child = func_0809FDBC((i32)self->schedule_context + 0x1CD4);
    if (child != 0) {
        standing = 0x267;
        walking = 0x26F;
        if (func_0809E510(*(PayloadArg *)&child) <= 59u) {
            if ((func_08035874(self) << 0x18) != 0) {
                standing = 0xC;
            }
        } else if ((func_08035874(self) << 0x18) != 0) {
            standing = 0x277;
        } else if ((func_0809E518(child) << 0x18) == 0) {
            standing = 0x26B;
            walking = 0x273;
        }
        func_0803569C(self, standing);
        func_080356D4(self, walking);
    }
}

DEFINE_NPC_SCHEDULE_REFRESH(NpcEntitySlot23_UpdateSchedule,
                            NpcEntitySlot23_RefreshAnimationIds, BabyActorView)

EC void * NpcEntitySlot23_CreateSpriteController(BabyActorView * self)
{
    u8 * p = self->schedule_context;
    void * r = (void *)func_0809FDBC((i32)p + 0x1CD4);
    void * o;

    if (r != 0)
    {
        NpcEntitySlot23_RefreshAnimationIds(self);

        u32 v = func_0809E518((i32)r) ? 4 : 1;

        o = func_08032250(__builtin_new(140), self, 4, 0x1B, 0, v, 0, false);
    }
    else
    {
        o = 0;
    }

    return o;
}

struct IdleAnimationTable
{
    /* +0 */ IdleAnimationEntry entries[4];
};

EC u32 func_080D099C(void);
EC u32 func_080D0688(u32 a, u32 b);

EC void func_08034C48(void * self, void * a1);

EC void NpcEntitySlot23_TickIdleAnimation(BabyActorView * self, void * a1)
{
    if (self->controller != 0
        && func_0809FDBC((i32)self->schedule_context + 0x1CD4) != 0
        && func_0809E510() <= 59
        && func_08035874(self))
    {
        u32 v;
        u32 n = self->idleFrames;

        if (n != 0)
        {
            v = n - 1;
        }
        else
        {
            IdleAnimationTable tab;
            u32 i;

            tab = *(IdleAnimationTable const *)gIdleAnimations;

            v = func_080D0688(func_080D099C(), 100);
            for (i = 0; i < 4; i++)
            {
                if (v < tab.entries[i].weight)
                {
                    func_0803569C(self, tab.entries[i].animation_id);
                    break;
                }
                v -= tab.entries[i].weight;
            }
            v = func_080D0688(func_080D099C(), 120) + 120;
        }
        self->idleFrames = v;
    }

    func_08034C48(self, a1);
}

EC u32 NpcEntitySlot23_GetSelectorContext(BabyActorView * self)
{
    return (u32)self->schedule_context;
}

// # NpcEntitySlot23
//
// The field factory constructs this ANpcEntity subclass for slot `0x23`, using a `0x4C`-byte allocation. Vtable `0x080E5D58` links the update, sprite controller and schedule overrides. The update uses the countdown at `+0x48` initialized by the constructor. The idle animation translation unit is preserved intact. The original class name and character identity remain unconfirmed.
//
// The slot subclass sequence ends here: `0x08036D9C` starts a separate AActorEntity-derived lifecycle with vtable `0x080E6768`, followed by its destructor.
//
// | Address | Function | Evidence |
// |---|---|---|
// | `0x08036BC0` | `NpcEntitySlot23_Construct` | calls ANpcEntity with schedule 0x080F221C and installs vtable 0x080E5D58 and clears the timer at 0x48 |
// | `0x08036C04` | `NpcEntitySlot23_RefreshAnimationIds` | selects a pair of animation IDs based on current NPC availability and state |
// | `0x08036C84` | `NpcEntitySlot23_UpdateSchedule` | vtable slot 0x3C runs the base schedule and refreshes animation IDs when mode exceeds one |
// | `0x08036CA0` | `NpcEntitySlot23_CreateSpriteController` | vtable slot 0x30 conditionally allocates a 0x8C-byte controller after refreshing animation IDs |
// | `0x08036CFC` | `NpcEntitySlot23_TickIdleAnimation` | vtable slot 0x18 handles the idle countdown and weighted animation selection then calls the base update |
// | `0x08036D98` | `NpcEntitySlot23_GetSelectorContext` | returns the context pointer stored at 0x34 |
