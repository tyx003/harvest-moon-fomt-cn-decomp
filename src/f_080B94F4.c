#include "prelude.h"
#undef EC

void func_080B9BD8(u8 *p);
void func_080B9C28(u8 *p);
void func_080B9C2C(u8 *p);
void func_080B9C30(u8 *p);
void func_080B9C34(u8 *p);
void func_080B9C38(u8 *p);

void func_080B94F4(void *arg0) {
    u32 i;
    for (i = 0; i <= 1; i++) {
        u32 off = i * 0x40;
        u8 *p = arg0;
        p += 0x6C;
        p += off;
        switch (*(u32 *)p) {
        case 1:
            func_080B9BD8((u8 *)arg0 + 0x6C + i * 0x40);
            break;
        case 2:
            func_080B9C28((u8 *)arg0 + 0x6C + i * 0x40);
            break;
        case 4:
            func_080B9C2C((u8 *)arg0 + 0x6C + i * 0x40);
            break;
        case 0:
            func_080B9C30((u8 *)arg0 + 0x6C + i * 0x40);
            break;
        case 3:
            func_080B9C34((u8 *)arg0 + 0x6C + i * 0x40);
            break;
        case 5:
            func_080B9C38((u8 *)arg0 + 0x6C + i * 0x40);
            break;
        }
    }
}
