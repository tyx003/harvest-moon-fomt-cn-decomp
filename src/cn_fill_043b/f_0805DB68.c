#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080FA898[];

void func_0805DC04(void *a, i32 b, i32 c, i32 d, i32 e, i32 f, i32 g);
void func_0805DCAC(void *a, i32 b, i32 c, i32 d, i32 e);

void func_0805DB68(void *arg0) {
    i32 r4;
    i32 r6;
    i32 r7;
    i32 tmp;
    i32 val14C;
    i32 r2;
    u8 idx;
    u8 *base;
    u8 *p;
    i32 r3;
    void *r5;

    r5 = arg0;

    *(u16 *)((u8 *)r5 + 0x2CE) = 0;

    r4 = 0;
    r6 = (i32)D_080FA898;

    do {
        r2 = r4 << 4;
        val14C = *(u16 *)((u8 *)r5 + 0x14C);
        val14C = val14C - 0x20;
        r2 = r2 - val14C;

        p = (u8 *)r5 + 0xAE0;
        p = p + r4;
        idx = *p;
        base = (u8 *)((((idx << 2) + idx) << 2) + (i32)r6);
        tmp = *(i16 *)(base + 0x10);

        func_0805DC04(r5, 0x90, r2, 3, tmp, 4, 0xA);
        r4 += 1;
    } while (r4 <= 9);

    r4 = 0;
    r7 = 1;
    r6 = 8;
    do {
        r3 = r4 + 0x0D;
        func_0805DCAC(r5, r6, 4, r3, r7);
        r6 += 16;
        r4 += 1;
    } while (r4 <= 6);

    tmp = *(i32 *)((u8 *)r5 + 0xAD0);
    func_0805DC04(r5, 0x88, 4, 1, tmp, 5, 0xA);
}
