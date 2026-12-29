#include "prelude.h"
EC void * func_08036D9C(void *, void *, void *, u32, u32);

extern "C" {
// RoamingNpcFactory_CreateSouthTownRoamingNpc1
#define RoamingNpcFactory_CreateSouthTownRoamingNpc1 func_080377F0

EC void *__builtin_new(i32);

EC void func_08036FD8(void *, const void *);
extern u32 D_080E7330[];

static inline void Init0(void*p,i32 a,u32 b,i32 c){func_08036D9C(p,a,b,c,0);}
void *RoamingNpcFactory_CreateSouthTownRoamingNpc1(i32 arg0, u32 arg1, i32 arg2) {
    void *obj;
    u16 rect[4];
    u16 *p;
    u16 x, y;

    obj = __builtin_new(0x48);
    Init0(obj,arg0,arg1,0x71C);
    *(u32 *)((u8 *)obj + 0x14) = (u32)D_080E7330;
    ((struct { u8 low:2, rest:6; } *)((u8 *)obj + 0x44))->low = arg2;
    p = rect;
    x = 0x160;
    y = 0xD8;
    rect[0] = x;
    p[1] = y;
    p[2] = x + 0x38;
    p[3] = 0xE8;
    func_08036FD8(obj, p);
    return obj;
}
}

extern "C" {
// RoamingNpcFactory_CreateSouthTownRoamingNpc2
#define RoamingNpcFactory_CreateSouthTownRoamingNpc2 func_08037864

EC void *__builtin_new(i32);

EC void func_08036FD8(void *, const void *);
extern u32 D_080E72EC[];
static inline void Init1(void*p,i32 a,u32 b,i32 c){func_08036D9C(p,a,b,c,11);}
void *RoamingNpcFactory_CreateSouthTownRoamingNpc2(i32 arg0,u32 arg1,i32 arg2){
void *obj; u16 rect[4]; u16 *p; u16 x,y;
obj=__builtin_new(0x48);
Init1(obj,arg0,arg1,0x2AC);
*(u32*)((u8*)obj+0x14)=(u32)D_080E72EC;
((struct {u8 low:2,rest:6;}*)((u8*)obj+0x44))->low=arg2;
p=rect;x=0x398;y=0x120;
rect[0]=x;p[1]=y;p[2]=x+0x148;p[3]=y+8;
func_08036FD8(obj,p);return obj;
}
}

extern "C" {
// RoamingNpcFactory_CreateYodelRanchHouseRoamingNpc
#define RoamingNpcFactory_CreateYodelRanchHouseRoamingNpc func_080378DC


static inline void init37(void *q, void *a, void *b, u32 t, u32 k) {
    func_08036D9C(q, (void *)a, (void *)b, k, t);
}

void *RoamingNpcFactory_CreateYodelRanchHouseRoamingNpc(void *a, void *b) {
    u8 *p = (u8 *)__builtin_new(0x44);
    init37(p, a, b, 12, 0x379);
    *(u32 *)(p + 0x14) = 0x080E669C;
    return p;
}
}

extern "C" {
// RoamingNpcFactory_CreateInnSecondFloorRoamingNpc
#define RoamingNpcFactory_CreateInnSecondFloorRoamingNpc func_08037914


static inline void init39(void *q, void *a, void *b, u32 t, u32 k) {
    func_08036D9C(q, (void *)a, (void *)b, k, t);
}

void *RoamingNpcFactory_CreateInnSecondFloorRoamingNpc(void *a, void *b) {
    u8 *p = (u8 *)__builtin_new(0x44);
    init39(p, a, b, 10, 0x207);
    *(u32 *)(p + 0x14) = 0x080E6658;
    return p;
}
}

// RoamingNpcFactory_ConstructInnSecondFloorRoamingNpc
#define RoamingNpcFactory_ConstructInnSecondFloorRoamingNpc func_0803794C


// 0x0803794C (40 bytes)
//
// Same constructor pattern as 0x080378DC but for an already allocated object:
// the (game_object, actor) pair is simply forwarded.


EC void * RoamingNpcFactory_ConstructInnSecondFloorRoamingNpc(void * self, void * a1, void * a2)
{
    func_08036D9C(self, (void *)a1, (void *)a2, 0x207, 10);
    *(void **)((char *)self + 0x14) = (void *)0x080E6658;

    return self;
}

// RoamingNpcFactory_ConstructYodelRanchHouseRoamingNpc
#define RoamingNpcFactory_ConstructYodelRanchHouseRoamingNpc func_08037974


// 0x08037974 (40 bytes)
//
// 0x0803794C with the 0x379 tag / 12 sub-id and the 0x080E669C vtable.


EC void * RoamingNpcFactory_ConstructYodelRanchHouseRoamingNpc(void * self, void * a1, void * a2)
{
    func_08036D9C(self, (void *)a1, (void *)a2, 0x379, 12);
    *(void **)((char *)self + 0x14) = (void *)0x080E669C;

    return self;
}

// RoamingNpcFactory_ConstructSouthTownRoamingNpc2
#define RoamingNpcFactory_ConstructSouthTownRoamingNpc2 func_0803799C


// 0x0803799C (96 bytes)
//
// Factory with the +0x44 sub-kind bitfield and a 4 x i16 box that is widened
// after a Box(920, 288) construction.


struct UnkFlag_0803799C
{
    /* +0 */ u32 unk_00 : 2;
    /* +0 */ u32 unk_02 : 6;
};

struct Box_0803799C
{
    /* +0 */ i16 x1, y1, x2, y2;

    Box_0803799C() {}
    Box_0803799C(u32 x, u32 y) : x1(x), y1(y), x2(x), y2(y) {}
};

EC void * RoamingNpcFactory_ConstructSouthTownRoamingNpc2(void * self, void * a1, void * a2,
                                                  u32 a3)
{
    func_08036D9C(self, (void *)a1, (void *)a2, 0x2AC, 11);
    *(void **)((char *)self + 0x14) = (void *)0x080E66E0;

    ((UnkFlag_0803799C *)((char *)self + 0x44))->unk_00 = a3;

    Box_0803799C box(920, 288);
    u32 x = 920;
    u32 y = 288;

    box.x2 = x + 328;
    box.y2 = y + 8;

    func_08036FD8(self, &box);

    return self;
}

// RoamingNpcFactory_ConstructSouthTownRoamingNpc1
#define RoamingNpcFactory_ConstructSouthTownRoamingNpc1 func_080379FC


// 0x080379FC (92 bytes)
//
// Factory twin of 0x080377F0 (same 72-byte entity, same tag 0x71C / vtable
// 0x080E6724 / same default box).
//
// Byte-exact notes:
//   * the +0x44 sub-kind is a 2-bit bitfield write (agbcc emits the
//     `movs r0,#3 / ands / ldrb / movs r0,#4 / negs / ands / orrs / strb`
//     insert sequence only for a bitfield store).
//   * the default box is `Box(352, 216)` widened afterwards; the extra `x`
//     local keeps 352 live so the `x2` store reuses it (`adds r1, #56`)
//     instead of materialising 408 from scratch.


struct UnkFlag_080379FC
{
    /* +0 */ u32 unk_00 : 2;
    /* +0 */ u32 unk_02 : 6;
};

struct Box_080379FC
{
    /* +0 */ i16 x1, y1, x2, y2;

    Box_080379FC() {}
    Box_080379FC(u32 x, u32 y) : x1(x), y1(y), x2(x), y2(y) {}
};

EC void * RoamingNpcFactory_ConstructSouthTownRoamingNpc1(void * self, void * a1, void * a2,
                                                  u32 a3)
{
    func_08036D9C(self, (void *)a1, (void *)a2, 0x71C, 0);
    *(void **)((char *)self + 0x14) = (void *)0x080E6724;

    ((UnkFlag_080379FC *)((char *)self + 0x44))->unk_00 = a3;

    Box_080379FC box(352, 216);
    u32 x = 352;

    box.x2 = x + 56;
    box.y2 = 232;

    func_08036FD8(self, &box);

    return self;
}
