// Marie | NPC slot 0x0C
#include "npc_bachelorette.hh"

#define NpcEntitySlot0C_Construct func_08035DDC
#define NpcEntitySlot0C_RefreshAnimationIds func_08035E18
#define NpcEntitySlot0C_UpdateSchedule func_08035ECC
#define NpcEntitySlot0C_CreateSpriteController func_08035EE8

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot0C_Construct, vtable_080E6318, d_080F45D0,
                          0x813, 0x817, 0x3F6)

DEFINE_BACHELORETTE_ANIMATIONS(NpcEntitySlot0C_RefreshAnimationIds, 0x0C,
                               0x813, 0x817, 0x827, 0x82F, 0x833,
                               (((u32)game[0x216C] << 25) >> 30))

DEFINE_BACHELORETTE_UPDATES(NpcEntitySlot0C_UpdateSchedule, NpcEntitySlot0C_CreateSpriteController,
                            NpcEntitySlot0C_RefreshAnimationIds)
