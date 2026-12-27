/* HMcn semantic names: generated ABI aliases */
#define SceneWindowsAndObjectCache_GetOrBuildFieldObjectPalette func_0801FA48
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080AC3A4(void *base, i32 index);

i32 SceneWindowsAndObjectCache_GetOrBuildFieldObjectPalette(void *base, i32 index) {
    u8 *b = (u8 *)base + 0x19C;
    u8 *p = b + index;
    i32 v;
    v = *p - 0x10;
    if (v < 0) {
        v = func_080AC3A4(b, index);
        *p = v + 0x10;
    }
    return v;
}
