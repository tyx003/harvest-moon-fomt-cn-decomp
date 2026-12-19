#include "prelude.h"
#include "gbaio.h"
#undef EC

i32 func_080D0692(i32, i32);

i32 func_080CFF60(void) {
    u8 *t;
    i32 d;
    t = *(u8 **)(MEM_IWRAM + 0x420);
    d = *(i32 *)(t + 0x20);
    if (d == 0) return 0;
    return func_080D0692(100 * *(i32 *)(t + 0x1C), d);
}

void sub_080D395C(u8 id, void *fn);

void sub_080D28D4(void);

i32 sub_0800053C(i32);
void sub_08000508(void);
void sub_08009954(void *, i32);

void sub_080D79DC(void *a, i32 b);

void sub_0800997C(void *, i32);

void sub_080D7A44(void *a, i32 b);
