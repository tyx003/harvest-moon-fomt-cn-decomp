// Ann 琳 | NPC slot 0x19
#include "npc_bachelorette.hh"

#define NpcEntitySlot19_Construct func_08036658
#define NpcEntitySlot19_SelectAnimation func_08036694
#define NpcEntitySlot19_UpdateSchedule func_08036758
#define NpcEntitySlot19_CreateSpriteController func_08036774

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot19_Construct, 0x080E5F98, 0x080F3C38,
                          0x7BE, 0x7C2, 0x3F3)

struct __attribute__((packed)) AnimationFlags
{
    u8 bytes[0x216B];
    u32 pad : 7;
    u32 value : 2;
};

DEFINE_BACHELORETTE_ANIMATIONS(NpcEntitySlot19_SelectAnimation, 0x19,
                               0x7BE, 0x7C2, 0x7D2, 0x7CA, 0x7CE,
                               ((const AnimationFlags *)game)->value)

DEFINE_BACHELORETTE_UPDATES(NpcEntitySlot19_UpdateSchedule, NpcEntitySlot19_CreateSpriteController,
                            NpcEntitySlot19_SelectAnimation)
