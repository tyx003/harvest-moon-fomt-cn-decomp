#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08051044(u8 *object, i32 value) {
    i32 r = value + object[0x18];
    if (r > 2) {
        r -= 3;
    }
    return r;
}

i32 func_08050CD8(u8 *object);

void func_0803EC20(void);

void *func_0803F5C8(u8 *object, i32 arg1, i32 arg2);

i32 func_0803BDB4(i32, i32, i32, i32, i32, i32, i32);

void func_0803BD7C(i32 a, i32 b, i32 c, i32 d, i32 e, i32 f);
