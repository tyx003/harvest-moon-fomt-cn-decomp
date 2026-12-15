#include "prelude.h"
#undef EC

void *func_080A40D0(void *);

void *func_080A5324(i16 *out, u8 *arg1, i32 arg2, i32 arg3) {
    i32 x, y, x78, y50, w, h, dx, dy, nx, ny, maxX, maxY;
    void *res;

    x = *(i16 *)(arg1 + 0xA);
    y = *(i16 *)(arg1 + 0xE);
    x78 = x + 0x78;
    y50 = y + 0x50;
    res = func_080A40D0(*(void **)(arg1 + 4));
    w = *(u16 *)((u8 *)res + 0x20) * 8;
    h = *(u16 *)((u8 *)res + 0x22) * 8;
    dx = arg2 - x78;
    dy = arg3 - y50;
    nx = x + dx;
    if (nx < 0) {
        nx = 0;
    } else {
        maxX = w - 0xF0;
        if (nx > maxX) nx = maxX;
    }
    ny = y + dy;
    if (ny < 0) {
        ny = 0;
    } else {
        maxY = h - 0xA0;
        if (ny > maxY) ny = maxY;
    }
    out[0] = nx;
    out[1] = ny;
    return out;
}
