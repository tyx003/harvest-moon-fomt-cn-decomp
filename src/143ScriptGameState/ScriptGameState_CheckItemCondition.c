#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800DC14(void *);
i8 func_0800DBF0(i32);
i32 func_0800DB10(i8 *);
i32 func_0800DC28(i32);
i32 func_0800F970(i32, i32);
i32 func_0800B3F0(i32, i32);
static inline i32 add(i32 a, i32 b){ return a + b; }

i32 func_0804DF20(void *arg0, i32 arg1) {
    i32 *base;
    i32 r4;
    i8 sp0;
    u8 r7;
    base = (i32 *)((u8 *)arg0 + 0x350);
    r4 = add(*base, 0x1C34);
    if (func_0800DC14((void *)r4) << 24) return 1;
    r7 = 0;
    sp0 = func_0800DBF0(r4);
    if (func_0800DB10(&sp0) == arg1) {
        i32 t;
        t = func_0800DC28(r4) ^ 0x63;
        r7 = (u32)(((0 - t) | t)) >> 31;
    }
    if (r7) return 1;
    if (func_0800F970(*base + 0x1C38, arg1)) return 1;
    if (func_0800B3F0(*base + 0x380, arg1)) return 1;
    return 0;
}
