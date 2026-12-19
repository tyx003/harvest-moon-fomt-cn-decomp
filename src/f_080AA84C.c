#include "prelude.h"
#undef EC

void func_080DBD30(void*, void*);
u32 func_080AB1C0(i32);
i32 func_080D314C(i32, void*, i32);

typedef struct {
    i32 a, b, c, d;
    u8 e[4];
    i32 f, g;
    i16 h, i;
    i16 j[4];
    i32 k, l, m;
} UnkABA6C;

i32 func_080AB474(i32 self);

u32 func_080AB264(u8 *table, u32 count);

void func_080AA84C(void *p, i32 a, i32 b) {
    void **q;
    ((i32 *)p)[0] = a;
    ((i32 *)p)[1] = b;
    q = (void **)((u8 *)p + 8);
    if (q[2]) {
        func_080DBD30(q, ((void **)q[1])[1]);
        ((void **)q[1])[2] = q[1];
        ((void **)q[1])[1] = 0;
        ((void **)q[1])[3] = q[1];
        q[2] = 0;
    }
}
