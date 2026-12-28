// Popuri 珀布利 | NPC slot 0x03
#include "npc_bachelorette.hh"

#define NpcEntitySlot03_Construct func_0803595C
#define NpcEntitySlot03_RefreshAnimationIds func_08035998
#define NpcEntitySlot03_UpdateSchedule func_08035A4C
#define NpcEntitySlot03_CreateSpriteController func_08035A68

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot03_Construct, vtable_080E6558, d_080F181C,
                          0x22F, 0x233, 0x3E1)

DEFINE_BACHELORETTE_ANIMATIONS(NpcEntitySlot03_RefreshAnimationIds, 0x03,
                               0x22F, 0x233, 0x23F, 0x247, 0x24B,
                               (((u32)game[0x216B] << 25) >> 30))

DEFINE_BACHELORETTE_UPDATES(NpcEntitySlot03_UpdateSchedule, NpcEntitySlot03_CreateSpriteController,
                            NpcEntitySlot03_RefreshAnimationIds)
