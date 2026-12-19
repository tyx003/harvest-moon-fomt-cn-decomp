#include "prelude.h"

typedef struct { u8 x; u8 y; u16 z; } PackedXY;
extern "C" PackedXY func_080C75A0(i32 unused, u8 x) {
    PackedXY v;
    v.x = x;
    v.y = 0;
    while (v.x > 4) { v.x = v.x - 5; v.y = v.y + 1; }
    v.x = (v.x << 4) + 0x50;
    v.y = (v.y << 4) + 0x28;
    return v;
}
