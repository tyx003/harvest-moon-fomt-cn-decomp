#define MovingActorConstruction_CreateVtable6658 func_08037914
#include "prelude.h"

extern void *__builtin_new(u32);
extern void func_08036D9C(void *, void *, void *, u32, u32);

static inline void init39(void *q, void *a, void *b, u32 t, u32 k) {
    func_08036D9C(q, a, b, k, t);
}

void *MovingActorConstruction_CreateVtable6658(void *a, void *b) {
    u8 *p = (u8 *)__builtin_new(0x44);
    init39(p, a, b, 10, 0x207);
    *(u32 *)(p + 0x14) = 0x080E6658;
    return p;
}
