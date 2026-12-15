#include "prelude.h"
#undef EC

i32 func_080D099C(void);

void func_080B9AF8(u8 *p) {
    u32 n = 100;
    u32 r = (n * (func_080D099C() & 0xFFFF)) >> 16;
    u8 s = p[0x22];

    if (p[0x22] <= 0x50) {
        if (p[0x2F] != 0) {
            if (r <= 0x1D) *(i32 *)(p + 0x10) = 0;
            else if (r <= 0x2C) *(i32 *)(p + 0x10) = 1;
            else if (r <= 0x3B) *(i32 *)(p + 0x10) = 2;
            else *(i32 *)(p + 0x10) = 3;
        } else {
            if (r <= 0x22) *(i32 *)(p + 0x10) = 0;
            else if (r <= 0x36) *(i32 *)(p + 0x10) = 1;
            else if (r <= 0x4A) *(i32 *)(p + 0x10) = 2;
            else *(i32 *)(p + 0x10) = 3;
        }
    } else if ((u8)(s - 0x51) <= 0x9F) {
        if (p[0x2F] != 0) {
            if (r <= 0x22) *(i32 *)(p + 0x10) = 0;
            else if (r <= 0x2C) *(i32 *)(p + 0x10) = 1;
            else if (r <= 0x36) *(i32 *)(p + 0x10) = 2;
            else *(i32 *)(p + 0x10) = 3;
        } else {
            if (r <= 0x27) *(i32 *)(p + 0x10) = 0;
            else if (r <= 0x36) *(i32 *)(p + 0x10) = 1;
            else if (r <= 0x45) *(i32 *)(p + 0x10) = 2;
            else *(i32 *)(p + 0x10) = 3;
        }
    } else if (p[0x22] > 0xF0) {
        if (p[0x2F] != 0) {
            if (r <= 0x27) *(i32 *)(p + 0x10) = 0;
            else if (r <= 0x2C) *(i32 *)(p + 0x10) = 1;
            else if (r <= 0x31) *(i32 *)(p + 0x10) = 2;
            else *(i32 *)(p + 0x10) = 3;
        } else {
            if (r <= 0x2C) *(i32 *)(p + 0x10) = 0;
            else if (r <= 0x36) *(i32 *)(p + 0x10) = 1;
            else if (r <= 0x40) *(i32 *)(p + 0x10) = 2;
            else *(i32 *)(p + 0x10) = 3;
        }
    }
}
