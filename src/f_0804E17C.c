#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800DC14(i32);
u8 func_0800DBF0(i32);
i32 func_0800DB10(i8 *);
i32 func_0800F90C(i32, i32);
i32 func_0800B524(i32, i32);
static inline i32 eq(i32 a, i32 b) { return a == b; }

i32 func_0804E17C(void *p, i32 a) {
    i32 v;
    i8 s;
    u8 *obj = (u8 *)*(i32 *)((u8 *)p + 0x350) + 0x1C34;
    if ((u8)func_0800DC14((i32)obj) == 0) {
        s = func_0800DBF0((i32)obj);
        if (eq(func_0800DB10(&s), a)) return 1;
    }
    obj = (u8 *)p + 0x350;
    v = func_0800F90C(*(i32 *)obj + 0x1C38, a);
    if (v != -1) return 1;
    if (func_0800B524(*(i32 *)obj + 0x380, a) != v) return 1;
    return 0;
}
