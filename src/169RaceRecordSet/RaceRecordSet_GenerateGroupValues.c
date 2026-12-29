#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0680(i32, i32);
i32 func_080D0688(i32, i32);
i32 func_080D099C(void);
extern i32 D_080F9F5C[][4];

void func_08057CF4(u8 *obj, u32 kind) {
    i32 flag;
    u8 *dst;
    i32 i;
    u8 *p2c;
    i32 t;
    i32 a, b;

    {
        i32 f;
        if ((obj[0x2C] & 3) == 2)
            f = (obj[0x2E] >> 5) & 1;
        else
            f = 0;
        flag = f;
    }
    dst = obj + 0xC;
    i = 0;
    p2c = obj + 0x2C;
    do {
        if (flag == 0)
            t = i;
        else
            switch (kind) {
            case 1:
            case 3: t = i; break;
            case 2: t = 4; break;
            case 4: t = 5; break;
            default: t = 6; break;
            }
        a = D_080F9F5C[t][0];
        b = D_080F9F5C[t][1];
        dst[0] = func_080D0688(func_080D099C(), b - a) + a;
        a = D_080F9F5C[t][2];
        b = D_080F9F5C[t][3];
        dst[1] = func_080D0688(func_080D099C(), b - a) + a;
        dst[2] = obj[((u32)p2c[0] << 0x1E >> 0x1C) + i];
        {
            i32 d = 250 - dst[0];
            i32 q = func_080D0680(d * d, 1000);
            *(u16 *)(dst + 4) = q + ((func_080D099C() & 3) + 1);
        }
        i += 1;
        dst += 8;
    } while (i <= 3);
}
