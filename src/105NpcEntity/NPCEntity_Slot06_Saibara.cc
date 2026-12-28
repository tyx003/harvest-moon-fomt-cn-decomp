// Saibara | NPC slot 0x06
#include "npc_entity_common.hh"

#define NpcEntitySlot06_Construct func_08035B6C
#define NpcEntitySlot06_CreateSpriteController func_08035BA8

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot06_Construct, vtable_080E6498, d_080F7058,
                       0x9A1, 0x9A1 + 4, 0x403)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot06_CreateSpriteController, 0)
