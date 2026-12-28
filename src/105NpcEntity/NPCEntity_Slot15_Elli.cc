// Elli | NPC slot 0x15
#include "npc_bachelorette.hh"

#define NpcEntitySlot15_Construct func_08036324
#define NpcEntitySlot15_RefreshAnimationIds func_08036360
#define NpcEntitySlot15_UpdateSchedule func_08036414
#define NpcEntitySlot15_CreateSpriteController func_08036430

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot15_Construct, 0x080E60D8, 0x080F55F0,
                          0x884, 0x888, 0x3FA)

DEFINE_BACHELORETTE_ANIMATIONS(NpcEntitySlot15_RefreshAnimationIds, 0x15,
                               0x884, 0x888, 0x89C, 0x894, 0x898,
                               (((u32)game[0x216C] << 29) >> 30))

DEFINE_BACHELORETTE_UPDATES(NpcEntitySlot15_UpdateSchedule, NpcEntitySlot15_CreateSpriteController,
                            NpcEntitySlot15_RefreshAnimationIds)
