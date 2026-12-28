// Barley 穆奇 | NPC slot 0x04
#include "npc_entity_common.hh"

#define NpcEntitySlot04_Construct func_08035A98
#define NpcEntitySlot04_CreateSpriteController func_08035AD4

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot04_Construct, vtable_080E6518, d_080F7ED4,
                       0x9EF, 0x9EF + 4, 0x406)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot04_CreateSpriteController, 3)
