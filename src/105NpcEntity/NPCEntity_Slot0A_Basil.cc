// Basil | NPC slot 0x0A
#include "npc_entity_common.hh"

#define NpcEntitySlot0A_Construct func_08035D08
#define NpcEntitySlot0A_CreateSpriteController func_08035D44

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot0A_Construct, vtable_080E6398, d_080F421C,
                       0x80B, 0x80B + 4, 0x3F5)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot0A_CreateSpriteController, 2)
