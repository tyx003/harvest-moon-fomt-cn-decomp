// WCFLAGS: -mlong-calls
// 该函数用 -mlong-calls 编译：直接调用 IWRAM 里的 D_030004DC 时，
// agbcc 会生成 `ldr r4,=D_030004DC; bl _call_via_r4`，且被调地址装载
// 排在参数搬运之后（与 ROM 0x080A4484 逐字节一致）。
#include "prelude.h"
#undef EC

typedef i32 Fn080A4A7C(i32, i32, i32, i32, i32, i32, i32, i32, i32);

extern Fn080A4A7C D_030004DC;

i32 func_080A4484(u8 *obj, i32 a1, i32 a2, i32 a3, i32 a4, i32 a5, i32 a6, i32 a7) {
    i32 v = *(i32 *)(obj + 8);
    i32 kind;
    i32 extra;

    if ((-v | v) < 0) {
        kind = *(u16 *)(obj + 0xC);
        extra = (i32)(obj + 0x10);
        return D_030004DC(a1, a2, a3, a4, a5, a6, a7, kind, extra);
    }
    return 0;
}
