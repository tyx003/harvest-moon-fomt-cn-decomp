// Karen | NPC slot 0x13
#include "npc_bachelorette.hh"

#define NpcEntitySlot13_Construct func_0803618C
#define NpcEntitySlot13_RefreshAnimationIds func_080361C4
#define NpcEntitySlot13_UpdateSchedule func_08036278
#define NpcEntitySlot13_CreateSpriteController func_08036294

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot13_Construct, 0x080E6158, 0x080F2E40,
                          0x691, 0x695, 0x3F0)

DEFINE_BACHELORETTE_ANIMATIONS(NpcEntitySlot13_RefreshAnimationIds, 0x13,
                               0x691, 0x695, 0x6A1, 0x6AD, 0x6B1,
                               (((u32)game[0x216C] << 27) >> 30))

DEFINE_BACHELORETTE_UPDATES(NpcEntitySlot13_UpdateSchedule, NpcEntitySlot13_CreateSpriteController,
                            NpcEntitySlot13_RefreshAnimationIds)
