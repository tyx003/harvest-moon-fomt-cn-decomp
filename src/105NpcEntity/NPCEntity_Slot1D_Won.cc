// Won | NPC slot 0x1D
#include "npc_entity_common.hh"

#define NpcEntitySlot1D_Construct func_080369DC
#define NpcEntitySlot1D_CreateSpriteController func_08036A14

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot1D_Construct, 0x080E5E98, 0x080F51D8,
                          0x857, 0x85B, 0x3F8)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot1D_CreateSpriteController, 0)
