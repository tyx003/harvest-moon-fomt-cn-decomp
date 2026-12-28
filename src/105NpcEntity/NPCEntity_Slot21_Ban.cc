// Ban | NPC slot 0x21
#include "npc_entity_common.hh"

#define NpcEntitySlot21_Construct func_08036B58
#define NpcEntitySlot21_CreateSpriteController func_08036B94

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot21_Construct, 0x080E5D98, 0x080F636C,
                          0x8D8, 0x8DC, 0x3FE)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot21_CreateSpriteController, 0)
