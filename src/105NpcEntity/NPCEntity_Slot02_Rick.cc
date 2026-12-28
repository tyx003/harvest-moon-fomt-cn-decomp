// Rick | NPC slot 0x02
#include "npc_entity_common.hh"

#define NpcEntitySlot02_Construct func_080358F8
#define NpcEntitySlot02_CreateSpriteController func_08035930

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot02_Construct, vtable_080E6598, d_080F12DC,
                       0x213, 0x213 + 4, 0x3E0)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot02_CreateSpriteController, 0)
