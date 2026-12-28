// Sasha | NPC slot 0x12
#include "npc_entity_common.hh"

#define NpcEntitySlot12_Construct func_08036124
#define NpcEntitySlot12_CreateSpriteController func_08036160

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot12_Construct, 0x080E6198, 0x080F3834,
                          0x6C5, 0x6C9, 0x3F1)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot12_CreateSpriteController, 0)
