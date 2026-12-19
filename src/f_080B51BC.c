#include "prelude.h"
#undef EC

typedef struct {
    i32 a;      /* 0x00 */
    i32 b;      /* 0x04 */
    i32 c;      /* 0x08 */
    i32 d;      /* 0x0C */
    u8 pad10[0x0E];
    u16 x;      /* 0x1E */
    u16 y;      /* 0x20 */
    u8 pad22;
    u8 id;      /* 0x23 */
    u8 pad24[5];
    u8 f29;     /* 0x29 */
    u8 pad2A[7];
    u8 f31;     /* 0x31 */
    u8 pad32[0x0D];
    u8 f3F;     /* 0x3F */
} Unit;
typedef struct {
    u8 pad[0x6C];
    Unit units[2];
    u8 pad2[0xB5E - 0xEC];
    u8 id;
} Ctx;
void func_080B8828(Ctx *, i32);
void func_080B51BC(Ctx *p)
{
    i32 i;
    for (i = 0; i < 2; i++) {
        p->units[i].x = 0x7800;
        p->units[i].y = (i * 0x60 + 0xE8) << 6;
        p->units[i].id = p->id;
        p->units[i].f31 = 1;
        p->units[i].f29 = 1;
        p->units[i].a = 2;
        p->units[i].b = 2;
        p->units[i].f3F = 0;
    }
    p->units[0].c = 3;
    p->units[0].d = 3;
    p->units[1].c = 1;
    p->units[1].d = 1;
    func_080B8828(p, 0);
    func_080B8828(p, 1);
}
