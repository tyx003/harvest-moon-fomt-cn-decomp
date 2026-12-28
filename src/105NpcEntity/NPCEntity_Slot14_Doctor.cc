// Doctor | NPC slot 0x14
#include "npc_entity_common.hh"

#define NpcEntitySlot14_Construct func_080362C4
#define NpcEntitySlot14_CreateSpriteController func_080362F8

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot14_Construct, 0x080E6118, 0x080F286C,
                          0x320, 0x324, 0x3E6)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot14_CreateSpriteController, 0)
