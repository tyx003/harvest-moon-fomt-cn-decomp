// Thomas | NPC slot 0x0D
#include "npc_entity_common.hh"

#define NpcEntitySlot0D_Construct func_08035F18
#define NpcEntitySlot0D_CreateSpriteController func_08035F54

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot0D_Construct, 0x080E62D8, 0x080F5228,
                          0x85F, 0x863, 0x3F9)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot0D_CreateSpriteController, 0)
