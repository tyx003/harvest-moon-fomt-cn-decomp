// Cliff | NPC slot 0x17
#include "npc_entity_common.hh"

#define NpcEntitySlot17_Construct func_080364C4
#define NpcEntitySlot17_RefreshAnimationIdsAndField21 func_080364FC
#define NpcEntitySlot17_UpdateSchedule func_08036540
#define NpcEntitySlot17_CreateSpriteController func_0803655C

DEFINE_NPC_CONSTRUCTOR_AT(NpcEntitySlot17_Construct, 0x080E6058, 0x080F2354,
                          0x27B, 0x27F, 0x3E4)

EC void func_0803569C(void * self, u32 anim);
EC void func_080356D4(void * self, u32 anim);

EC void NpcEntitySlot17_RefreshAnimationIdsAndField21(void * self)
{
    u32 standing = 0x27B;
    u32 walking = 0x27F;
    u8 field21 = 2;
    u8 * context = *(u8 **)((char *)self + 52);

    if ((((u32)*(u8 *)(context + 0x2181) << 30) >> 30) == 1)
    {
        standing += 24;
        field21 = 1;
    }

    func_0803569C(self, standing);
    func_080356D4(self, walking);

    *(u8 *)((char *)self + 33) = field21;
}

DEFINE_NPC_SCHEDULE_REFRESH(NpcEntitySlot17_UpdateSchedule,
                            NpcEntitySlot17_RefreshAnimationIdsAndField21, void)
DEFINE_NPC_TYPE5_CONTROLLER(NpcEntitySlot17_CreateSpriteController,
                            NpcEntitySlot17_RefreshAnimationIdsAndField21, void)
