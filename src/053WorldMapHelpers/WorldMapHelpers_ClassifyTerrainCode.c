/* HMcn semantic names: generated ABI aliases */
#define WorldMapHelpers_ClassifyTerrainCode func_080171A0
#include "prelude.h"

i32 WorldMapHelpers_ClassifyTerrainCode(u32 *p) {
    u32 v = (*p << 24) >> 26;
    switch (v - 0x1B) {
    default:
    case 0: case 4: case 8: return 0;
    case 1: case 5: case 9: return 1;
    case 2: case 6: case 10: return 2;
    case 3: case 7: case 11: return 3;
    }
}

i32 sub_08017480(u32 *p);

u32 sub_0802BC5C(u8 *obj);

typedef struct { i32 a, b; } Rect21610;
Rect21610 sub_08021610(i16 *in);
