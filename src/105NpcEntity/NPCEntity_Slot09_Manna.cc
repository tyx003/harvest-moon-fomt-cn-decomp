// Manna | NPC slot 0x09
#include "npc_entity_common.hh"

#define NpcEntitySlot09_Construct func_08035CA4
#define NpcEntitySlot09_CreateSpriteController func_08035CDC

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot09_Construct, vtable_080E63D8, d_080F5F20,
                       0x8D0, 0x8D0 + 4, 0x3FD)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot09_CreateSpriteController, 0)
