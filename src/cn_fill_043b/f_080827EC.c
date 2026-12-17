#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800B524(u8 *p, i32 kind);
i32 func_0800F90C(void *p, i32 kind);
i32 func_0800DC14(void *entry);
u32 func_0800DBF0(u8 *p);
i32 func_0800DB10(u8 *p);

static inline i32 equal(i32 a, i32 b) { return a == b; }

i32 func_080827EC(u8 *arg0, i32 arg1) {
    u8 sp0;
    i32 r;
    i32 ret;

    ret = 1;
    r = func_0800B524((u8 *)(*(i32 *)(arg0 + 8) + 0x380), arg1);
    if (r != -1 || func_0800F90C((void *)(*(i32 *)(arg0 + 8) + 0x1C38), arg1) != r)
        ret = 0;
    if ((u8)func_0800DC14((void *)(*(i32 *)(arg0 + 8) + 0x1C34)) == 0) {
        sp0 = func_0800DBF0((u8 *)(*(i32 *)(arg0 + 8) + 0x1C34));
        if (equal(func_0800DB10(&sp0), arg1))
            ret = 0;
    }
    return ret;
}
