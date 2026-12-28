// Lilia 莉莉娅 | NPC slot 0x01
#include "npc_entity_common.hh"

#define NpcEntitySlot01_Construct func_08035890
#define NpcEntitySlot01_CreateSpriteController func_080358CC

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot01_Construct, vtable_080E65D8, d_080F2068,
                       0x25F, 0x25F + 4, 0x3E2)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot01_CreateSpriteController, 0)
