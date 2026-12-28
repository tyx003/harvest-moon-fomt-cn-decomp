// Jeff | NPC slot 0x11
#include "npc_entity_common.hh"

#define NpcEntitySlot11_Construct func_080360BC
#define NpcEntitySlot11_CreateSpriteController func_080360F8

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot11_Construct, 0x080E61D8, 0x080F2C64,
                          0x689, 0x68D, 0x3EF)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot11_CreateSpriteController, 0)
