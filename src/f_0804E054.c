#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800F170(i32);
i32 func_0800F1E4(i32);
i8 func_0800F238(i32);
i32 func_0800DF34(i8 *);
i32 func_0800F6F4(i32,i32);
i32 func_0800C040(i32);
i32 func_0800BA24(i32,i32);
static inline i32 eq(i32 a,i32 b){return a==b;}

i32 func_0804E054(void *p, i32 a) {
    i32 v;
    i32 w;
    i8 s;
    u8 *obj = (u8 *)*(i32 *)((u8 *)p + 0x350) + 0x1C2C;
    if ((u8)func_0800F170((i32)obj) == 0 && func_0800F1E4((i32)obj) == 1) {
        s = func_0800F238((i32)obj);
        if (eq(func_0800DF34(&s), a)) return 1;
    }
    v = func_0800F6F4(*(i32 *)((u8 *)p + 0x350) + 0x1C38, a);
    if (v != -1) return 1;
    w = func_0800C040(*(i32 *)((u8 *)p + 0x350) + 0x1F4);
    if (w == 0) return 0;
    if (func_0800BA24(w, a) == v) return 0;
    return 1;
}
