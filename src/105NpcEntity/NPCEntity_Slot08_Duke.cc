// Duke | NPC slot 0x08
#include "npc_entity_common.hh"

#define NpcEntitySlot08_Construct func_08035C40
#define NpcEntitySlot08_CreateSpriteController func_08035C78

DEFINE_NPC_CONSTRUCTOR(NpcEntitySlot08_Construct, vtable_080E6418, d_080F5BCC,
                       0x8C0, 0x8C0 + 4, 0x3FC)
DEFINE_NPC_SPRITE_CONTROLLER(NpcEntitySlot08_CreateSpriteController, 0)
