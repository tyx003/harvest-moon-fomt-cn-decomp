#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_0809DAE4(void *arg0, i32 arg1, i32 arg2) {
    u8 *p = (u8 *)arg0;
    i32 off;
    u16 v;
    u32 x;

    off = arg2 * 56;
    off = off + 4;
    p = p + off;
    arg1 = arg1 * 2;
    p = p + arg1;
    v = *(u16 *)p;
    x = ((u32)v << 28) >> 28;
    switch (x) {
        case 0: return (void *)0x08462520;
        case 1: return (void *)0x0846252C;
        case 2: return (void *)0x08462538;
        case 3: return (void *)0x08462544;
        case 4: return (void *)0x08462550;
        default: return 0;
    }
}
