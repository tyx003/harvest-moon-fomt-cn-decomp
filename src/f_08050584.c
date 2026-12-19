#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080AD794(void *arg0, i32 arg1, i32 arg2);
u32 func_080AD7B0(void *p, void *writer, void *control);

void func_08050584(u8 *obj, u8 *arg1, i32 arg2, i32 arg3)
{
    u8 *p;
    u8 *e;
    u8 *a;
    u8 *b;
    u32 bits5;
    u32 bits2;
    u32 t5;
    u32 t2;
    u32 r;
    i32 s;

    bits5 = ((u32)*arg1 << 25) >> 27;
    bits2 = (u32)*arg1 << 30;
    p = obj + 0xD0;
    bits2 >>= 30;
    t2 = bits2;
    if (t2 > 2) {
        t2 %= 3;
    }
    *(i16 *)(p + 0x16) = t2;
    t5 = bits5;
    if (t5 > 0x1B) {
        t5 %= 0x1C;
    }
    *(i16 *)(p + 0x14) = t5;
    *(u8 *)(p + 0x19) = 0;
    e = obj + 0xEC;
    func_080AD794(e, arg2, arg3);
    b = p;
    a = e;
    do {
        s = 0x080E6D20;
        r = func_080AD7B0(a, b, &s);
        s = 0x080E6D20;
    } while (r == 1);
}
