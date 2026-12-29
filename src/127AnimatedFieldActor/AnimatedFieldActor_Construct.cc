#include "prelude.h"

#define AnimatedFieldActor_Construct func_08039C2C

extern "C" {
typedef struct __attribute__((packed)) { u8 x; } Tiny;
typedef struct { u16 *p; i32 b; } Pair;
typedef Pair (*VFn)(void *, i32);
void *func_080005D4(i32);
void sub_080A4770(void *, void *, i32, i32);
void sub_080A4A30(void *, void *, i32, void *, i32, i32, Tiny);
void *func_080D30C8(void *, i32);
extern u8 D_080E6078[], D_080E7708[];
}
struct Data39 { u8 b[32]; static void *operator new(unsigned long, void *p) { return p; } };
static inline void InitSprite(void *dst, void *res) {
    u8 *obj = *(u8 **)res;
    Pair tmp = (*(VFn *)(obj + 0xC))(res, 0x91A);
    new(dst) Data39(((Data39(*)(void *, u16))(*(void **)(obj + 0x10)))(res, *tmp.p));
}
static inline void *ChildCtor(u8 *self, void **owner, void *res, i32 flag) {
    sub_080A4770(self, owner, 2, 0xF);
    *(i32 *)(self + 0x24) = (i32)D_080E6078;
    InitSprite(self + 0x28, res);
    *(u8 *)(self + 0x48) = flag;
    return self;
}
extern "C" void *AnimatedFieldActor_Construct(u8 *arg0, void **arg1, i32 arg2, i32 arg3) {
    Tiny zero;
    void *v4;
    *(i32 *)(arg0 + 0x4C) = (i32)D_080E7708;
    *(void **)arg0 = arg1;
    zero.x = 0;
    *(u16 *)(arg0 + 4) = arg2;
    sub_080A4A30(arg0 + 8, func_080D30C8(arg1, *(i32 *)((u8 *)*arg1 + 0x68)), arg2, arg1, 3, 0x1B, zero);
    if (arg3 == 1) {
        u8 *mem = (u8 *)func_080005D4(0x4C);
        v4 = ChildCtor(mem, arg1, func_080D30C8(arg1, *(i32 *)((u8 *)*arg1 + 0x68)), arg3);
    } else {
        v4 = NULL;
    }
    *(void **)(arg0 + 0x48) = v4;
    return arg0;
}
