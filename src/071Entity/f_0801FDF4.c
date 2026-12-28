#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_08021390(i16 *out, i16 *in);

i32 func_080D30C8(void *, i32);

i32 func_0801FDF4(void *p) {
    return func_080D30C8(*(void **)p, *(i32 *)((u8 *)*(void **)*(void **)p + 0x14)) == *(u16 *)((u8 *)p + 4);
}
