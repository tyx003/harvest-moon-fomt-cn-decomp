// Stu | NPC slot 0x10
#include "npc_entity_common.hh"

#define NpcEntitySlot10_Construct func_08036054
#define NpcEntitySlot10_CreateSpriteController func_08036090

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot10_Construct, 0x080E6218, 0x080F5A58,
                          0x8B8, 0x8BC, 0x3FB)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot10_CreateSpriteController, 1)
