#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080D31B0(void *dst, const void *src, u32 n) {
    u8 *d = dst;
    const u8 *s = src;

    if ((u32)s < (u32)d && (u32)d < (u32)s + n) {
        s += n;
        d += n;
        while (n-- != 0) {
            *--d = *--s;
        }
    } else {
        if (n > 15 && !(((u32)s | (u32)d) & 3)) {
            const u32 *sw = (const u32 *)s;
            do {
                *(u32 *)d = *sw++; d += 4;
                *(u32 *)d = *sw++; d += 4;
                *(u32 *)d = *sw++; d += 4;
                *(u32 *)d = *sw++; d += 4;
                n -= 16;
            } while (n > 15);
            while (n > 3) {
                *(u32 *)d = *sw++; d += 4;
                n -= 4;
            }
            s = (const u8 *)sw;
        }
        while (n-- != 0) {
            *d++ = *s++;
        }
    }
    return dst;
}
