#include "prelude.h"
#undef EC

void func_080B9BD8(u8 *p) {
    i32 m = *(i32 *)(p + 8);
    if (m == 0) {
        *(u16 *)(p + 0x20) -= *(u8 *)(p + 0x23);
    } else if (m == 1) {
        *(u16 *)(p + 0x1E) = *(u16 *)(p + 0x1E) + *(u8 *)(p + 0x23);
    } else if (m == 2) {
        *(u16 *)(p + 0x20) = *(u16 *)(p + 0x20) + *(u8 *)(p + 0x23);
    } else if (m == 3) {
        *(u16 *)(p + 0x1E) -= *(u8 *)(p + 0x23);
    }
}

#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
i32 D_080D1230(void);
void func_080B9940(u8 *obj, i32 i);

void func_080B996C(u8 *obj, i32 i);
