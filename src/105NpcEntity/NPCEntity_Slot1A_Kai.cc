// Kai | NPC slot 0x1A
#include "npc_entity_common.hh"

#define NpcEntitySlot1A_Construct func_080367A4
#define NpcEntitySlot1A_CreateSpriteController func_080367E0

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot1A_Construct, 0x080E5F58, 0x080F6854,
                          0x902, 0x906, 0x401)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot1A_CreateSpriteController, 0)
