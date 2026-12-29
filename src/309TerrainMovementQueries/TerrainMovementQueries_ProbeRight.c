#include "prelude.h"
#undef EC

void func_080ABB5C(void *, void *, i32 *, i32 *, i32 *, i32 *);
i32 func_080ABAA8(void *, void *);

void func_080AB3FC(u8 *obj) {
    register i16 *q;
    i16 rect[4];
    i32 base, x, y, w, h, res;
    register void *thing;
    i16 *p;

    *(i32 *)(obj + 0xC) = *(i32 *)(obj + 0x28);
    thing = obj + 0x14;
    p = (i16 *)(obj + 0x20);
    func_080ABB5C(thing, p, 0, 0, 0, (i32 *)(obj + 0xC));
    if (*(i32 *)(obj + 0x2C) != 0) {
        base = *(i32 *)(obj + 0xC) + *(i32 *)(obj + 0x2C);
        x = *(i16 *)(obj + 0x20);
        y = p[1];
        w = p[2];
        h = p[3];
        q = rect;
        { i32 sum = base + x; x = sum; }
        rect[0] = x;
        q[1] = y;
        q[2] = base + w;
        q[3] = h;
        res = func_080ABAA8(thing, q) ^ 1;
    } else {
        res = 0;
    }
    obj[0x13] = res;
}
