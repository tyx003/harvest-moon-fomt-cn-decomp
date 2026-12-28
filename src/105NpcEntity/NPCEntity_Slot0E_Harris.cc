// Harris | NPC slot 0x0E
#include "npc_entity_common.hh"

#define NpcEntitySlot0E_Construct func_08035F80
#define NpcEntitySlot0E_CreateSpriteController func_08035FBC

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot0E_Construct, 0x080E6298, 0x080F63A8,
                          0x8E4, 0x8E8, 0x3FF)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot0E_CreateSpriteController, 2)
