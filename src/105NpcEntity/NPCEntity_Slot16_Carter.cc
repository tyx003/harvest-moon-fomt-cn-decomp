// Carter | NPC slot 0x16
#include "npc_entity_common.hh"

#define NpcEntitySlot16_Construct func_08036460
#define NpcEntitySlot16_CreateSpriteController func_08036498

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot16_Construct, 0x080E6098, 0x080F6644,
                          0x8EC, 0x8F0, 0x400)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot16_CreateSpriteController, 0)
