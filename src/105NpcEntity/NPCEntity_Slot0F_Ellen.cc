// Ellen | NPC slot 0x0F
#include "npc_entity_common.hh"

#define NpcEntitySlot0F_Construct func_08035FEC
#define NpcEntitySlot0F_CreateSpriteController func_08036024

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot0F_Construct, 0x080E6258, 0x080F2C14,
                          0x685, 0x685, 0x3EE)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot0F_CreateSpriteController, 2)
