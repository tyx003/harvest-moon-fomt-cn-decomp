#include "prelude.h"

/* Keep all four archive getters in ROM order in this linked block. */
#define FieldObjectRuntime_GetSpriteArchiveF34 func_0801F9A0
#define FieldObjectRuntime_GetSpriteArchiveF04 func_0801F9AC
#define FieldObjectRuntime_GetSpriteArchiveED4 func_0801F9B8
#define FieldObjectRuntime_GetSpriteArchiveEA4 func_0801F9C4

extern "C" i32 FieldObjectRuntime_GetSpriteArchiveF34(i32 arg0) {
    return arg0 + 0xF34;
}

extern "C" i32 FieldObjectRuntime_GetSpriteArchiveF04(i32 arg0) {
    return arg0 + 0xF04;
}

extern "C" i32 FieldObjectRuntime_GetSpriteArchiveED4(i32 arg0) {
    return arg0 + 0xED4;
}

extern "C" i32 FieldObjectRuntime_GetSpriteArchiveEA4(i32 arg0) {
    return arg0 + 0xEA4;
}
