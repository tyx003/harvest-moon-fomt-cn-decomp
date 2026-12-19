#include "prelude.h"
#undef EC

typedef struct __attribute__((packed,aligned(2))) { u32 kind:10; u32 x:16; u32 y:16; } PacketA5;
void *func_080A40D0(i32 a);
i32 func_080A58F0(u8 *arg0, PacketA5 *pkt) {
    i16 pos[2];
    i16 *d1;
    i16 *d0;
    i16 *q;
    i32 x, y;
    i32 tileX, tileY;
    u32 h;
    i32 xb, yb;
    u32 i;
    i32 off;
    u8 *p;
    u32 m, t, mask;
    if ((((((u32)*(u16 *)pkt << 22) >> 22) == 1)) && *(i32 *)(arg0 + 0) == 1 && *(i32 *)(arg0 + 4) == 8) {
        x = (i16)pkt->x;
        if (x < 0) x += 7;
        tileX = x >> 3;
        y = (i16)pkt->y;
        if (y < 0) y += 7;
        tileY = y >> 3;
        d1 = pos;
        d0 = pos;
        d0[0] = tileX;
        d1[1] = tileY;
        h = *(u16 *)((u8 *)func_080A40D0(8) + 0x20);
        i = 0;
        p = arg0 + 0x10;
        q = pos;
        xb = q[0] * 2;
        yb = q[1] * h * 2;
        mask = 0x3FF;
        off = 8;
        do {
            m = (u16)(*(u16 *)(*(u32 *)(p + off) + xb + yb) & mask);
            if (m != mask) {
                if (m - 0x58 <= 0x3C) goto hit;
                if (m > 0x33) return 0;
hit:
                return 1;
            }
            off -= 4;
            i++;
        } while (i <= 2);
    }
    return 0;
}
