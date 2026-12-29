#include "prelude.h"
#include "roaming_behavior.hh"

// YodelRanchHouseRoamingNpc_SelectNextBehavior
#define YodelRanchHouseRoamingNpc_SelectNextBehavior func_0803757C
#define YodelRanchHouseRoamingNpc_GetBehaviorAnimation func_08037680
#define YodelRanchHouseRoamingNpc_GetBehaviorSpeed func_08037690


// 0x0803757C (164 bytes)
// hence `movs r0,#52; muls`), direction helper 0x08037690 (a switch),
// anim table 0x08037680.

EC u8 * CallViaR1(void * obj, void * fn);
EC u32 SelectWeightedBehavior(u32 base, u32 n);
EC u32 RandomBelow(u32 max);
EC u32 GetRelativeFacing(u32 a);
EC void SetRoamingFacing(void * self);
EC u32 YodelRanchHouseRoamingNpc_GetBehaviorSpeed(void * self, u32 i);
EC void SetRoamingSpeed(void * self, u32 v);
EC u32 YodelRanchHouseRoamingNpc_GetBehaviorAnimation(void * self, u32 i);
EC void SetRoamingAnimation(void * self, u32 anim);

struct Unk_0803757C_Vt
{
    STRUCT_PAD(0x00, 0x144);
    /* +144 */ void * unk_144;
};

struct Unk_0803757C_Obj
{
    /* +00 */ Unk_0803757C_Vt * vt;
};

EC u32 YodelRanchHouseRoamingNpc_SelectNextBehavior(void * self)
{
    Unk_0803757C_Obj * world = *(Unk_0803757C_Obj **)self;
    u8 * clockData = CallViaR1(world, world->vt->unk_144);
    u32 hour;
    u32 nightRow;
    u8 * timings;
    u32 behavior;
    u8 * timing;
    u32 framesPerSecond;
    u32 durationFrames;
    u32 turn;
    u8 * facing;
    u32 animation;
    u32 selectedIndex;

    // 06:00–20:59 选白天表，其余时间选夜间表。
    hour = ((u32)clockData[0x0A] << 27) >> 27;
    nightRow = 0;
    if (hour - 6 > 14)
        nightRow = 1;
    timings = (u8 *)YodelRanchHouseRoamingNpcTimings + nightRow * (YodelRanchHouseRoamingNpcActionCount * 4);

    // 按权重选动作，再将基础时长与随机增量换算为帧。
    selectedIndex = SelectWeightedBehavior((u32)timings, YodelRanchHouseRoamingNpcActionCount);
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
    SetRoamingSpeed(self, YodelRanchHouseRoamingNpc_GetBehaviorSpeed(self, behavior));
    animation = YodelRanchHouseRoamingNpc_GetBehaviorAnimation(self, behavior);
    if (*(u16 *)((char *)self + 0x22) != animation)
        SetRoamingAnimation(self, animation);

    return durationFrames;
}

// YodelRanchHouseRoamingNpc_CreateVisualController
#define YodelRanchHouseRoamingNpc_CreateVisualController func_08037620


// 0x08037620 (44 bytes)
EC void * __builtin_new(u32 size);
EC void * ConstructSpriteController(void * self, void * game_object, u32 a2, u32 a3,
                        u32 a4, u32 a5, u32 a6, bool a7);

EC void * YodelRanchHouseRoamingNpc_CreateVisualController(void * self)
{
    return ConstructSpriteController(__builtin_new(0x8C), self, 2, 27, 0, 8, 0, false);
}

// YodelRanchHouseRoamingNpc_ResetLocation
#define YodelRanchHouseRoamingNpc_ResetLocation func_0803764C



// 0x0803764C (52 bytes: 50 + 2 alignment)
EC void InitializeRanchHouseLocation(void * out);
EC void SetLocation__12AActorEntityRC13ActorLocation(void * self, void * loc);
EC void SetAnim__12AActorEntityUi(void * self, u32 anim);
EC u32 YodelRanchHouseRoamingNpc_GetBehaviorAnimation(void * self, u32 i);

EC void YodelRanchHouseRoamingNpc_ResetLocation(void * self)
{
    u8 loc[8];
    InitializeRanchHouseLocation(loc);
    SetLocation__12AActorEntityRC13ActorLocation(self, loc);
    u32 anim = YodelRanchHouseRoamingNpc_GetBehaviorAnimation(self, 0);
    if (*(u16 *)((char *)self + 0x22) != anim)
        SetAnim__12AActorEntityUi(self, anim);
}

// YodelRanchHouseRoamingNpc_GetBehaviorAnimation



// 0x08037680 (16 bytes)
extern u16 gUnk_080F161C[];

EC u32 YodelRanchHouseRoamingNpc_GetBehaviorAnimation(void * self, u32 i)
{
    return gUnk_080F161C[i];
}

// YodelRanchHouseRoamingNpc_GetBehaviorSpeed



// 0x08037690 (92 bytes: 22 code + 13-word jump table + 16 code)
// switch over a 0..12 state code.
EC u32 YodelRanchHouseRoamingNpc_GetBehaviorSpeed(void * self, u32 i)
{
    switch (i)
    {
    case 0:
    case 3:
    case 4:
    case 5:
    case 6:
    case 7:
    case 8:
    case 9:
    case 10:
    case 12:
    default:
        return 0;
    case 1:
        return 0x8000;
    case 2:
    case 11:
        return 0x10000;
    }
}

