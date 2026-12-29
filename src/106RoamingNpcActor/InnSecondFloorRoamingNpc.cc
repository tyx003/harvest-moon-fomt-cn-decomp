#include "prelude.h"
#include "roaming_behavior.hh"

// InnSecondFloorRoamingNpc_SelectNextBehavior
#define InnSecondFloorRoamingNpc_SelectNextBehavior func_080376EC
#define InnSecondFloorRoamingNpc_GetBehaviorAnimation func_080377CC
#define InnSecondFloorRoamingNpc_GetBehaviorSpeed func_080377DC


// 0x080376EC (128 bytes)
// 0x080377CC.
//
// Byte-exact note (the "register copy sinking" class): the call result must go
// through a *temporary* first --
// `adds r7, r0, #0` immediately after the bl (6 bytes early).

EC u32 SelectWeightedBehavior(u32 base, u32 n);
EC u32 RandomBelow(u32 max);
EC u32 GetRelativeFacing(u32 a);
EC void SetRoamingFacing(void * self);
EC u32 InnSecondFloorRoamingNpc_GetBehaviorSpeed(void * self, u32 dir);
EC void SetRoamingSpeed(void * self, u32 v);
EC u32 InnSecondFloorRoamingNpc_GetBehaviorAnimation(void * self, u32 i);
EC void SetRoamingAnimation(void * self, u32 anim);

EC u32 InnSecondFloorRoamingNpc_SelectNextBehavior(void * self)
{
    u8 * timings = (u8 *)InnSecondFloorRoamingNpcTimings;
    u32 behavior;
    u8 * timing;
    u32 framesPerSecond;
    u32 durationFrames;
    u32 turn;
    u8 * facing;
    u32 animation;
    u32 selectedIndex;

    // 按权重选动作，再将基础时长与随机增量换算为帧。
    selectedIndex = SelectWeightedBehavior((u32)timings, InnSecondFloorRoamingNpcActionCount);
    timing = timings + selectedIndex * RoamingTimingSize;
    behavior = selectedIndex;
    framesPerSecond = RoamingFramesPerSecond;
    durationFrames = timing[1] * framesPerSecond + RandomBelow(timing[2] * framesPerSecond);

    // 只有随机值 1 和 2 会尝试转向。
    turn = RandomBelow(4);
    if (turn != 0 && turn != 3)
    {
        facing = (u8 *)((char *)self + 0x20);
        turn = GetRelativeFacing(*facing);
        if (*facing != turn)
            SetRoamingFacing(self);
    }

    // 按新朝向设置速度，仅在动画变化时重新播放。
    SetRoamingSpeed(self, InnSecondFloorRoamingNpc_GetBehaviorSpeed(self, behavior));
    animation = InnSecondFloorRoamingNpc_GetBehaviorAnimation(self, behavior);
    if (*(u16 *)((char *)self + 0x22) != animation)
        SetRoamingAnimation(self, animation);

    return durationFrames;
}

// InnSecondFloorRoamingNpc_CreateVisualController
#define InnSecondFloorRoamingNpc_CreateVisualController func_0803776C


// 0x0803776C (44 bytes) -- byte-identical to func_08037620 except the bl target.
EC void * __builtin_new(u32 size);
EC void * ConstructSpriteController(void * self, void * game_object, u32 a2, u32 a3,
                        u32 a4, u32 a5, u32 a6, bool a7);

EC void * InnSecondFloorRoamingNpc_CreateVisualController(void * self)
{
    return ConstructSpriteController(__builtin_new(0x8C), self, 2, 27, 0, 8, 0, false);
}

// InnSecondFloorRoamingNpc_ResetLocation
#define InnSecondFloorRoamingNpc_ResetLocation func_08037798



// 0x08037798 (52 bytes: 50 + 2 alignment)
EC void InitializeInnLocation(void * out);
EC void SetLocation__12AActorEntityRC13ActorLocation(void * self, void * loc);
EC void SetAnim__12AActorEntityUi(void * self, u32 anim);
EC u32 InnSecondFloorRoamingNpc_GetBehaviorAnimation(void * self, u32 i);

EC void InnSecondFloorRoamingNpc_ResetLocation(void * self)
{
    u8 loc[8];
    InitializeInnLocation(loc);
    SetLocation__12AActorEntityRC13ActorLocation(self, loc);
    u32 anim = InnSecondFloorRoamingNpc_GetBehaviorAnimation(self, 0);
    if (*(u16 *)((char *)self + 0x22) != anim)
        SetAnim__12AActorEntityUi(self, anim);
}

// InnSecondFloorRoamingNpc_GetBehaviorAnimation



// 0x080377CC (16 bytes)
extern u16 gUnk_080F1644[];

EC u32 InnSecondFloorRoamingNpc_GetBehaviorAnimation(void * self, u32 i)
{
    return gUnk_080F1644[i];
}

// InnSecondFloorRoamingNpc_GetBehaviorSpeed



// 0x080377DC (20 bytes: 18 code + 2 alignment)
EC u32 InnSecondFloorRoamingNpc_GetBehaviorSpeed(void * self, u32 dir)
{
    // 1 为步行，0x8000 表示每帧移动半个像素（Q16）。
    if (dir == 1)
        return 0x8000;
    return 0;
}

