// Godness | NPC slot 0x1F
#include "npc_entity_common.hh"

#define NpcEntitySlot1F_Construct func_08036AA0
#define NpcEntitySlot1F_CreateSpriteController func_08036AD0

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot1F_Construct, 0x080E5E18, 0,
                          0x669, 0x66D, 0)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot1F_CreateSpriteController, 0)
