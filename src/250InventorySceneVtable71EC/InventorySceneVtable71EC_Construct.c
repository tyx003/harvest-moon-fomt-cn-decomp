#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080CD9AC(void *, i32);
typedef struct { u32 a, vt; i32 base; u8 pad[0x8c]; u8 flag; u8 pad2[0x63]; i32 x, y, z, s1, s2, owned_saved; u8 arg3, b; } O;
void *func_08090A20(O *p, i32 *owned, i32 arg2, u8 arg3) {
    i32 base;
    i32 *slot;
    i32 tmp;
    func_080CD9AC(p, arg2);
    p->vt = 0x080E71EC;
    p->flag = 0;
    p->x = (base = p->base) + 0x1C34;
    p->y = base + 0x1C2C;
    p->z = base + 0x1C38;
    p->s1 = 0;
    p->s2 = 0;
    slot = &p->owned_saved;
    tmp = *owned;
    *owned = 0;
    *slot = tmp;
    p->arg3 = arg3;
    *(u8 *)((u8 *)p + 0x118) = 0;
    return p;
}
