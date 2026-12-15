#include "prelude.h"
#undef EC

i32 func_080A5324(i32 *, u8 *, i32, i32);
i32 func_080D0680(i32, i32);
i32 func_080D0692(i32, i32);
u16 func_080D2F2C(i32);

void func_080A53F4(u8 *arg0, i32 arg1, i32 arg2, i32 arg3) {
    i32 out;
    i32 pos;
    i16 *pp;
    i32 ex;
    i32 ey;
    i32 dx;
    i32 dy;
    u32 dist;
    i32 n;
    i32 scale;
    i32 limit;
    i32 *p84;
    i32 *p88;
    i32 *p8C;

    func_080A5324(&out, arg0, arg1, arg2);
    pos = out;
    pp = (i16 *)&pos;
    if (arg3 == 0) {
        arg3 = 1;
    }
    ex = *(i16 *)(arg0 + 0xA);
    dx = pp[0] - ex;
    ey = *(i16 *)(arg0 + 0xE);
    dy = pp[1] - ey;
    if (dx != 0 || dy != 0) {
        dist = dx * dx + dy * dy;
        n = 0;
        limit = 0x3FFFFFFF;
        p84 = (i32 *)(arg0 + 0x84);
        p88 = (i32 *)(arg0 + 0x88);
        p8C = (i32 *)(arg0 + 0x8C);
        if (dist <= limit) {
            do {
                n++;
            } while ((dist << (n * 2)) <= limit);
        }
        scale = func_080D0692((i32)(u16)func_080D2F2C(dist << (n * 2)) >> n, arg3);
        if (scale == 0) {
            scale = 1;
        }
        *p84 = func_080D0680((pp[0] << 16) - *(i32 *)(arg0 + 8), scale);
        *p88 = func_080D0680((pp[1] << 16) - *(i32 *)(arg0 + 0xC), scale);
        *p8C = scale;
        return;
    }
    *(i32 *)(arg0 + 0x8C) = dy;
}
