#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0802EE80(void *, i32, i32);
u16 func_0802CEEC(void *);
void func_08031F44(void *, i32);
void func_080321C0(void *, i32);
i32 func_080D30C8(void *, i32);

i32 func_08024A34(void *p);

void func_08024DAC(u8 *p, i32 a) {
    p[0xC1] = 0;
    if (p[0xC2] == 0) {
        if (p[0xC0]) {
            u16 n;
            func_0802EE80(p, 0, 0);
            n = func_0802CEEC(p);
            if (*(u16 *)(p + 0x22) != n)
                func_08031F44(p, n);
        }
        func_080321C0(p, a);
    }
}
