#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0680(i32, i32);
i32 func_080D0688(i32, i32);
i32 func_080E069C(i32, u8 *);
extern u8 D_080F96D4[];
extern u8 D_080F9784[];
extern u8 D_080F9788[];

void func_0804E98C(i32 value, u8 *dest, u32 width) {
    u8 buf[12];
    u8 digits[12];
    u8 *end;
    u8 *p;
    u8 *tbl;
    u8 *q;
    u8 *d;
    i32 v2;
    u32 i;
    u32 j;
    u32 neg;
    u8 c;

    if (width != 0) {
        neg = 0;
        if (value < 0) {
            value = -value;
            neg = 1;
        }
        i = 0;
        end = buf + width;
        while (i < width) {
            q = digits + i;
            *q = func_080D0688(value, 10) + 0x30;
            value = func_080D0680(value, 10);
            if (value == 0) {
                i++;
                while (i < width) {
                    digits[i] = 0x20;
                    i++;
                }
                break;
            }
            i++;
        }
        if (neg != 0)
            digits[i] = 0x2D;
        for (j = 0; j < width; j++)
            buf[width - 1 - j] = digits[j];
        *end = 0;
    } else {
        v2 = value;
        d = buf;
        if (v2 < 0) {
            *d = 0x2D;
            d++;
            v2 = -v2;
        }
        func_080E069C(v2, d);
        buf[10] = 0;
    }
    p = buf;
    while ((c = *p) != 0) {
        if ((u8)(c - 0x30) <= 9)
            tbl = D_080F96D4 + c * 3;
        else if (c == 0x20)
            tbl = D_080F9784;
        else if (c == 0x2D)
            tbl = D_080F9788;
        else
            break;
        dest[0] = tbl[0];
        dest[1] = tbl[1];
        dest += 2;
        p++;
    }
    *dest = 0;
}
