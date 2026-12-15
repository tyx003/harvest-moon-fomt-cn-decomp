#include "prelude.h"
#undef EC

typedef struct __attribute__((packed,aligned(2))) {u16 kind:10;i16 x:16;i16 y:16;} Kind;
typedef struct { i32 kind, x1, y1, x2, y2, res; } RectEntry;
extern RectEntry D_08105184[];
i32 func_080A3FE0(Kind *k) {
    i32 ret = 7;
    i32 x = k->x / 8;
    i32 y = k->y / 8;
    i32 i;

    for (i = 0; i < 8; i++) {
        if (((u32)(*(u16 *)k << 22) >> 22) == D_08105184[i].kind && x >= D_08105184[i].x1 && x <= D_08105184[i].x2
            && y >= D_08105184[i].y1 && y <= D_08105184[i].y2) {
            ret = D_08105184[i].res; break;
        }
    }
    return ret;
}
