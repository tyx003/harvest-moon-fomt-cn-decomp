#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800F170(i32);
i32 func_0800F1E4(i32);
i32 func_0800F1EC(i32 *,i32);
i32 func_0800DC94(i32 *);
i32 func_0800F694(i32,i32);
i32 func_0800C028(i32);
i32 func_0800B798(i32,i32);
static inline i32 eq(i32 a,i32 b){return a==b;}

i32 func_0804E0E8(void *p, i32 a) {
    i32 v;
    i32 w;
    i32 s;
    u8 *obj = (u8 *)*(i32 *)((u8 *)p + 0x350) + 0x1C2C;
    if ((u8)func_0800F170((i32)obj) == 0 && func_0800F1E4((i32)obj) == 0) {
        func_0800F1EC(&s, (i32)obj);
        if (eq(func_0800DC94(&s), a)) return 1;
    }
    v = func_0800F694(*(i32 *)((u8 *)p + 0x350) + 0x1C38, a);
    if (v != -1) return 1;
    w = func_0800C028(*(i32 *)((u8 *)p + 0x350) + 0x1F4);
    if (w == 0) return 0;
    if (func_0800B798(w, a) == v) return 0;
    return 1;
}
