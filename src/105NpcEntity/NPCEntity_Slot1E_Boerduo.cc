// Boerduo | NPC slot 0x1E
#include "npc_entity_common.hh"

#define NpcEntitySlot1E_Construct func_08036A40
#define NpcEntitySlot1E_CreateSpriteController func_08036A70

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot1E_Construct, 0x080E5E58, 0,
                          0x679, 0x67D, 0)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot1E_CreateSpriteController, 2)
