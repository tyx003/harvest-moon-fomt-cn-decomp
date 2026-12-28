// Anna | NPC slot 0x0B
#include "npc_entity_common.hh"

#define NpcEntitySlot0B_Construct func_08035D74
#define NpcEntitySlot0B_CreateSpriteController func_08035DB0

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot0B_Construct, vtable_080E6358, d_080F4D9C,
                       0x84B, 0x84B + 4, 0x3F7)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot0B_CreateSpriteController, 0)
