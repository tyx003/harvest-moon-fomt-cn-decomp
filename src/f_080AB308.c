#include "prelude.h"
#undef EC

void func_080ABB5C(void *, void *, i32 *, i32 *, i32 *, i32 *);
i32 func_080ABAA8(void *, void *);

void func_080AB308(u8 *obj) {
    i16 rect[4];
    i16 *q;
    i32 base, x, y, w, h, res;
    void *thing;
    i16 *p;

    *(i32 *)(obj + 4) = -*(i32 *)(obj + 0x28);
    thing = obj + 0x14;
    p = (i16 *)(obj + 0x20);
    func_080ABB5C(thing, p, 0, (i32 *)(obj + 4), 0, 0);
    if (*(i32 *)(obj + 0x30) != 0) {
        base = *(i32 *)(obj + 4) - *(i32 *)(obj + 0x30);
        x = *(i16 *)(obj + 0x20);
        y = p[1];
        w = p[2];
        h = p[3];
        q = rect;
        rect[0] = x;
        q[1] = base + y;
        q[2] = w;
        q[3] = base + h;
        res = func_080ABAA8(thing, q) ^ 1;
    } else {
        res = 0;
    }
    obj[0x11] = res;
}
