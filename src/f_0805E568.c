#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef void (*Fn)(u8 *, u8 *, i32);

void *func_0805E568(u8 *arg0, u8 *arg1, i32 arg2, i32 arg3) {
    Fn fn;
    *(u8 **)arg0 = arg1;
    fn = (Fn)*(i32 *)(*(i32 *)arg1 + 0xC);
    fn(arg0 + 4, arg1, arg2);
    *(u16 *)(arg0 + 0xC) = 0;
    *(u16 *)(arg0 + 0xE) = *(u16 *)(*(u8 **)(arg0 + 4) + 2) << 8;
    *(u16 *)(arg0 + 0x10) = arg3;
    *(u8 *)(arg0 + 0x12) = 1;
    return arg0;
}

void *func_0805E4A4(u8 *arg0, u8 *arg1, u32 arg2);

typedef struct { i16 v[4]; } Rec;

void func_0805DCAC(u8 *arg0, i16 arg1, i16 arg2, i16 arg3, i16 arg4);
