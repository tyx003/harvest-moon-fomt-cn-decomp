#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u16 D_081003BA[];

void func_08094458(void *unused, u8 *dest, u8 *src) {
    u8 *s = src;
    u8 *d;
    u32 count = 0;
    u16 first;
    u16 c;
    u8 idx;

    if (*s != 0) {
        first = D_081003BA[0];
        d = dest;
        for (;;) {
            c = (u16)(s[1] | (s[0] << 8));
            s += 2;
            idx = 0;
            if (c != first) {
                for (;;) {
                    idx = (u8)(idx + 1);
                    if (idx > 0xF9) {
                        goto fail;
                    }
                    if (c == D_081003BA[idx]) {
                        break;
                    }
                }
            }
            if (idx > 0xF9) {
fail:
                *d = 0;
                goto done;
            }
            *d = (u8)(idx + 1);
            d++;
            count++;
            if (count > 6) {
                goto done;
            }
            if (*s == 0) {
                break;
            }
        }
    }
done:
    if (count <= 7) {
        do {
            dest[count] = 0;
            count++;
        } while (count <= 7);
    }
}
