// Gary | NPC slot 0x07
#include "npc_entity_common.hh"

#define NpcEntitySlot07_Construct func_08035BD4
#define NpcEntitySlot07_CreateSpriteController func_08035C10

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot07_Construct, vtable_080E6458, d_080F6AF0,
                       0x989, 0x989 + 4, 0x402)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot07_CreateSpriteController, 2)
