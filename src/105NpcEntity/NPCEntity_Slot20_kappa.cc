// kappa | NPC slot 0x20
#include "npc_entity_common.hh"

#define NpcEntitySlot20_Construct func_08036AFC
#define NpcEntitySlot20_CreateSpriteController func_08036B2C

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot20_Construct, 0x080E5DD8, 0,
                          0x7FE, 0x7FE, 0)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot20_CreateSpriteController, 0)
