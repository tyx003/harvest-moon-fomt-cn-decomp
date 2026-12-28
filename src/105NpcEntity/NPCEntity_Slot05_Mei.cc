// Mei | NPC slot 0x05
#include "npc_entity_common.hh"

#define NpcEntitySlot05_Construct func_08035B04
#define NpcEntitySlot05_CreateSpriteController func_08035B40

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot05_Construct, vtable_080E64D8, d_080F7A18,
                       0x9E7, 0x9E7 + 4, 0x405)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot05_CreateSpriteController, 1)
