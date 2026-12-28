#define MovingActorConstruction_CreateVtable669C func_080378DC
#include "prelude.h"

extern void *__builtin_new(u32);
extern void func_08036D9C(void *, void *, void *, u32, u32);

static inline void init37(void *q, void *a, void *b, u32 t, u32 k) {
    func_08036D9C(q, a, b, k, t);
}

void *MovingActorConstruction_CreateVtable669C(void *a, void *b) {
    u8 *p = (u8 *)__builtin_new(0x44);
    init37(p, a, b, 12, 0x379);
    *(u32 *)(p + 0x14) = 0x080E669C;
    return p;
}
