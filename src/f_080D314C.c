#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080D314C(void *dst, const void *src, u32 n) {
    u8 *d = dst;
    const u8 *s = src;
    if (n > 15 && !(((u32)s | (u32)dst) & 3)) {
        u32 *dw = (u32 *)dst;
        do {
            *dw++ = *(u32 *)s; s += 4;
            *dw++ = *(u32 *)s; s += 4;
            *dw++ = *(u32 *)s; s += 4;
            *dw++ = *(u32 *)s; s += 4;
            n -= 16;
        } while (n > 15);
        while (n > 3) {
            *dw++ = *(u32 *)s; s += 4;
            n -= 4;
        }
        d = (u8 *)dw;
    }
    while (n-- != 0) {
        *d++ = *s++;
    }
    return dst;
}
