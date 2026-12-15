#include "prelude.h"
#undef EC

i32 sub_0803A8B8(i32, i32, i32, i32, i32);
u8 *GetMapHeader(i32);
i32 sub_080005E8(i32);
i32 func_080CF560(i32);
void *func_080AC424(i32, i32 *);
void func_080ABDC0(void *, void *, i32 *, i32 *, i32 *, i32 *);

i32 func_080AD4BC(i32 unused, i32 a);

void *func_080AD15C(void **out);

void func_080AB5D8(void *p) {
    *(i32 *)((u8 *)p + 0) = *(i32 *)((u8 *)p + 0x24);
    func_080ABDC0((u8 *)p + 0x10, (u8 *)p + 0x1C, (i32 *)p, 0, 0, 0);
}
