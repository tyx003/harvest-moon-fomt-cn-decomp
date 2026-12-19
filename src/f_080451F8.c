#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080A02B0(void *, i32);
u32 func_0809DED4(void *);
u32 func_0809DEDC(void *);
u32 func_0809DEE4(void *);
u32 func_0809DEEC(void *);

i32 func_080451F8(void *arg0, i32 arg1, u8 arg2) {
    void *r = func_080A02B0((void *)(*(i32 *)((u8 *)arg0 + 0x350) + 0x1CD4), arg1);
    if (r == 0)
        return 0;
    if (arg2 == 0) {
        if (func_0809DED4(r) != 5)
            return 0;
        return func_0809DEDC(r);
    }
    if (func_0809DEE4(r) != 4)
        return 0;
    return func_0809DEEC(r);
}

void func_080519A4(u8 *base, i32 x, i32 y, i32 t);
