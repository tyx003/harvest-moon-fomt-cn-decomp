#include "prelude.h"
#include "roaming_behavior.hh"

// SouthTownRoamingNpc1_SelectNextBehavior
#define SouthTownRoamingNpc1_SelectNextBehavior func_08037228
#define SouthTownRoamingNpc1_GetBehaviorAnimation func_080373AC
#define SouthTownRoamingNpc1_GetBehaviorSpeed func_080373BC

// 0x08037228 (168 bytes)
//
// "random idle" tick for one NPC family.  Picks one entry out of a
// the entry's two bytes * 60, sometimes re-rolls the facing byte, then
// pushes the direction + anim through the shared helpers.
//
// Byte-exact notes:

EC u8 * CallViaR1(void * obj, void * fn);
EC u32 SelectWeightedBehavior(u32 base, u32 n);
EC u32 RandomBelow(u32 max);
EC u32 GetRelativeFacing(u32 a);
EC void SetRoamingFacing(void * self);
EC u32 SouthTownRoamingNpc1_GetBehaviorSpeed(void * self, u32 dir);
EC void SetRoamingSpeed(void * self, u32 v);
EC u32 SouthTownRoamingNpc1_GetBehaviorAnimation(void * self, u32 i);
EC void SetRoamingAnimation(void * self, u32 anim);

struct Unk_08037228_Vt
{
    STRUCT_PAD(0x00, 0x144);
    /* +144 */ void * unk_144;
};

struct Unk_08037228_Obj
{
    /* +00 */ Unk_08037228_Vt * vt;
};

EC u32 SouthTownRoamingNpc1_SelectNextBehavior(void * self)
{
    Unk_08037228_Obj * world = *(Unk_08037228_Obj **)self;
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
    timings = (u8 *)SouthTownRoamingNpc1Timings + nightRow * SouthTownRoamingNpc1ActionCount * 4;

    // 按权重选动作，再将基础时长与随机增量换算为帧。
    selectedIndex = SelectWeightedBehavior((u32)timings, SouthTownRoamingNpc1ActionCount);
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
    SetRoamingSpeed(self, SouthTownRoamingNpc1_GetBehaviorSpeed(self, behavior));
    animation = SouthTownRoamingNpc1_GetBehaviorAnimation(self, behavior);
    if (*(u16 *)((char *)self + 0x22) != animation)
        SetRoamingAnimation(self, animation);

    return durationFrames;
}

// SouthTownRoamingNpc1_CreateVisualController
#define SouthTownRoamingNpc1_CreateVisualController func_080372D0

// 0x080372D0 (44 bytes)
EC void * __builtin_new(u32 size);
EC void * ConstructSpriteController(void * self, void * game_object, u32 a2, u32 a3,
                        u32 a4, u32 a5, u32 a6, bool a7);

EC void * SouthTownRoamingNpc1_CreateVisualController(void * self)
{
    return ConstructSpriteController(__builtin_new(0x8C), self, 2, 9, 0, 7, 0, false);
}

extern "C" {
// SouthTownRoamingNpc1_ResetLocation
#define SouthTownRoamingNpc1_ResetLocation func_080372FC

EC void sub_080377D8();

typedef u8 *(*Fn)(u8 *);
typedef struct { u8 pad[8]; u8 a:3; u8 extra:5; u8 b:2; u8 c:5; u8 spare:1; u8 kind:5; u8 hi:3; } Rec;
void *sub_080A18C0(void *arg0, u32 arg1);
struct __attribute__((packed,aligned(2))) Position327 { u32 id:10; i32 x:16; i32 y:16; };
void sub_08032130(u8 *p, struct Position327 *q);
void func_0801FCCC(void *arg0, i32 arg1);
u32 func_080D0706(u32 a, u32 b);
void SouthTownRoamingNpc1_ResetLocation(u8 *arg0) {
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
    if (weekday.day == 0 || *(u32 *)q != 0) goto fail;
    sub_080A18C0(rec, ((u32)obj[0x44] << 0x1E) >> 0x1E);
    sub_08032130(obj, (struct Position327 *)rec);
    v = ((i32 (*)(void *, i32))sub_080377D8)(obj, 0);
    if (*(u16 *)(obj + 0x22) != v) SetRoamingAnimation(obj, v);
    return;
fail:
    func_0801FCCC(obj, fallback);
}
}

// SouthTownRoamingNpc1_GetBehaviorAnimation

// 0x080373AC (16 bytes)
extern u16 gUnk_080F1560[];

EC u32 SouthTownRoamingNpc1_GetBehaviorAnimation(void * self, u32 i)
{
    return gUnk_080F1560[i];
}

// SouthTownRoamingNpc1_GetBehaviorSpeed

// 0x080373BC (20 bytes: 18 code + 2 alignment)
EC u32 SouthTownRoamingNpc1_GetBehaviorSpeed(void * self, u32 dir)
{
    // 1 为步行，0x8000 表示每帧移动半个像素（Q16）。
    if (dir == 1)
        return 0x8000;
    return 0;
}

