#include "prelude.h"

typedef struct
{
    u8 lo : 6;
    u8 hi : 2;
} Bits814;

void func_0809E79C(u8 *obj)
{
    Bits814 *b;
    switch (((u32)obj[0x14] << 26) >> 26) {
    case 4:  obj[0x15] |= 2; break;
    case 9:  obj[0x15] |= 4; break;
    case 14: obj[0x15] |= 8; break;
    case 19: obj[0x15] |= 0x10; break;
    case 24: obj[0x15] |= 0x20; break;
    case 29: obj[0x15] |= 0x40; break;
    }
    b = (Bits814 *)(obj + 0x14);
    b->lo = 0;
}
