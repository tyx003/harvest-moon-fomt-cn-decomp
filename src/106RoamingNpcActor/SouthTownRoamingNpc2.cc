#include "prelude.h"
#include "roaming_behavior.hh"

// SouthTownRoamingNpc2_SelectNextBehavior
#define SouthTownRoamingNpc2_SelectNextBehavior func_080373D0
#define SouthTownRoamingNpc2_GetBehaviorAnimation func_08037558
#define SouthTownRoamingNpc2_GetBehaviorSpeed func_08037568

// 0x080373D0 (168 bytes)

EC u8 * CallViaR1(void * obj, void * fn);
EC u32 SelectWeightedBehavior(u32 base, u32 n);
EC u32 RandomBelow(u32 max);
EC u32 GetRelativeFacing(u32 a);
EC void SetRoamingFacing(void * self);
EC u32 SouthTownRoamingNpc2_GetBehaviorSpeed(void * self, u32 dir);
EC void SetRoamingSpeed(void * self, u32 v);
EC u32 SouthTownRoamingNpc2_GetBehaviorAnimation(void * self, u32 i);
EC void SetRoamingAnimation(void * self, u32 anim);

struct Unk_080373D0_Vt
{
    STRUCT_PAD(0x00, 0x144);
    /* +144 */ void * unk_144;
};

struct Unk_080373D0_Obj
{
    /* +00 */ Unk_080373D0_Vt * vt;
};

EC u32 SouthTownRoamingNpc2_SelectNextBehavior(void * self)
{
    Unk_080373D0_Obj * world = *(Unk_080373D0_Obj **)self;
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
    timings = (u8 *)SouthTownRoamingNpc2Timings + nightRow * SouthTownRoamingNpc2ActionCount * 4;

    // 按权重选动作，再将基础时长与随机增量换算为帧。
    selectedIndex = SelectWeightedBehavior((u32)timings, SouthTownRoamingNpc2ActionCount);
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
    SetRoamingSpeed(self, SouthTownRoamingNpc2_GetBehaviorSpeed(self, behavior));
    animation = SouthTownRoamingNpc2_GetBehaviorAnimation(self, behavior);
    if (*(u16 *)((char *)self + 0x22) != animation)
        SetRoamingAnimation(self, animation);

    return durationFrames;
}

// SouthTownRoamingNpc2_CreateVisualController
#define SouthTownRoamingNpc2_CreateVisualController func_08037478

// 0x08037478 (48 bytes: 46 + 2 alignment)
EC void * __builtin_new(u32 size);
EC void * ConstructSpriteController(void * self, void * game_object, u32 a2, u32 a3,
                        u32 a4, u32 a5, u32 a6, bool a7);

EC void * SouthTownRoamingNpc2_CreateVisualController(void * self)
{
    return ConstructSpriteController(__builtin_new(0x8C), self, 4, 12, 2, 12, 0, false);
}

extern "C" {
// SouthTownRoamingNpc2_ResetLocation
#define SouthTownRoamingNpc2_ResetLocation func_080374A8

EC void sub_0803762C();

typedef u8 *(*Fn)(u8 *);
typedef struct { u8 pad[8]; u8 a:3; u8 extra:5; u8 b:2; u8 c:5; u8 spare:1; u8 kind:5; u8 hi:3; } Rec;
void *sub_080A17D0(void *arg0, u32 arg1);
struct __attribute__((packed,aligned(2))) Position327 { u32 id:10; i32 x:16; i32 y:16; };
void sub_08032130(u8 *p, struct Position327 *q);
void func_0801FCCC(void *arg0, i32 arg1);
u32 func_080D0706(u32 a, u32 b);
void SouthTownRoamingNpc2_ResetLocation(u8 *arg0) {
    u8 *obj = arg0;
    u8 *base = *(u8 **)obj;
    Fn fp = *(Fn *)(*(u8 **)base + 0x144);
    u8 *t = fp(base);
    u8 *q = t;
    u32 kind = ((Rec *)q)->kind;
    u16 rec[4];
    u16 fallback = 0x234;
    u32 seven = 7;
    i32 a, b, c, x, v;
    struct { u32 day:3; } weekday;
    if (kind - 6 > 9) goto fail;
    a = ((Rec *)q)->a;
    b = ((Rec *)q)->b;
    c = ((Rec *)q)->c;
    a += 6;
    x = c + (b * 30 + a * 120);
    if ((u32)x > 6) x = func_080D0706(x, seven);
    weekday.day = x;
    if (weekday.day == 1 || *(u32 *)q != 0) goto fail;
    sub_080A17D0(rec, ((u32)obj[0x44] << 0x1E) >> 0x1E);
    sub_08032130(obj, (struct Position327 *)rec);
    v = ((i32 (*)(void *, i32))sub_0803762C)(obj, 0);
    if (*(u16 *)(obj + 0x22) != v) SetRoamingAnimation(obj, v);
    return;
fail:
    func_0801FCCC(obj, fallback);
}
}

// SouthTownRoamingNpc2_GetBehaviorAnimation

// 0x08037558 (16 bytes)
extern u16 gUnk_080F15A4[];

EC u32 SouthTownRoamingNpc2_GetBehaviorAnimation(void * self, u32 i)
{
    return gUnk_080F15A4[i];
}

// SouthTownRoamingNpc2_GetBehaviorSpeed

// 0x08037568 (20 bytes: 18 code + 2 alignment)
EC u32 SouthTownRoamingNpc2_GetBehaviorSpeed(void * self, u32 dir)
{
    // 1 为步行，0x8000 表示每帧移动半个像素（Q16）。
    if (dir == 1)
        return 0x8000;
    return 0;
}

