#define MovingActorConstruction_CreateVtable6724 func_080377F0
#include "prelude.h"

extern void *__builtin_new(i32);
extern i32 func_08036D9C(void *, i32, u32, i32, i32);
extern void func_08036FD8(void *, u16 *);
extern u32 D_080E7330[];

static inline void Init(void*p,i32 a,u32 b,i32 c){func_08036D9C(p,a,b,c,0);}
void *MovingActorConstruction_CreateVtable6724(i32 arg0, u32 arg1, i32 arg2) {
    void *obj;
    u16 rect[4];
    u16 *p;
    u16 x, y;

    obj = __builtin_new(0x48);
    Init(obj,arg0,arg1,0x71C);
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
