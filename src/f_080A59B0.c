#include "prelude.h"
#undef EC

typedef struct {
    u32 pad0;
    i32 unk4;
    u8 pad1[8];
    u16 *rows[1];
    u8 pad2[0x15];
    u8 unk29;
    u8 pad3[2];
    u8 *flags;
} LayerObj;

typedef struct { u8 a:1; u8 b:7; } Rec;

void *func_080A40D0(i32);

void func_080A59B0(LayerObj *obj, i32 layer, i16 *point, u32 w, u32 h) {
    u32 x, y;
    i32 i, o;
    u8 *row;
    i32 width;

    width = *(u16 *)((u8 *)func_080A40D0(obj->unk4) + 0x20);

    for (y = 0; y < h; y++) {
        for (x = 0; x < w; x++) {
            i = point[0] + x + width * (point[1] + y);
            o = i * 2;
            row = (u8 *)obj->rows[layer];
            *(u16 *)(row + o) = 0x3FF;
            ((Rec *)(obj->flags + i * 4))->a = 0;
            *(u16 *)(obj->flags + i * 4 + 2) &= 1;
        }
    }
    obj->unk29 = 1;
}
