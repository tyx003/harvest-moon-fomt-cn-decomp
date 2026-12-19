#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_0808BACC (matched), with its names changed by decomp.wtf */
i32 func_0800DC14(void *);
i8 func_0800DBF0(void *);
i32 func_0800F170();
i32 func_0800F04C(void *);
u8 *func_0800FCBC(u8 *, i32);
i32 *func_0800FDF8(i32, i32);
void func_08050B54(void *, void *, i32, i32);
i32 func_080CD994(void *, i32, i32);
u8 *func_080CE86C(void *, u8 *, u8 *, i32);
u8 *func_080CEF10(void *, u8 *, i32);
u8 *func_080CF2BC(void *, u8 *, i32);
extern u8 D_080FFAE0[];
typedef struct __attribute__((packed)) { i32 v; } P4;
typedef struct __attribute__((packed)) { volatile i32 v; } P4v;

void func_08090DC0(u8 *p, i32 n)
{
    void *result;
    P4 b;
    P4v a;
    u8 c, d;
    result = 0;
    *(u8 *)(p + 0x98) = 0;
    switch (n) {
    case 0: {
        void **slot = (void **)(p + 0xFC);
        if ((func_0800DC14(*slot) << 0x18) == 0) {
            c = func_0800DBF0(*slot);
            result = func_080CE86C(p, p + 0x98, &c, 1);
        }
        break;
    }
    case 9: {
        i32 *rec = (i32 *)(p + 0x100);
        if ((func_0800F170(*rec) << 0x18) == 0)
            result = func_080CEF10(p, p + 0x98, *rec);
        break;
    }
    default:
        if (n <= 8) {
            i32 *bag = (i32 *)(p + 0x104);
            if ((func_0800DC14((void *)func_0800FDF8(*bag, func_080CD994(p, n, 0))) << 0x18) == 0) {
                void *f = p + 0x98;
                d = func_0800DBF0((void *)func_0800FDF8(*bag, func_080CD994(p, n, 0)));
                result = func_080CE86C(p, f, &d, 0);
            }
        } else {
            b.v = *(i32 *)func_0800FCBC((u8 *)*(i32 *)(p + 0x104), func_080CD994(p, n, 0));
            if ((func_0800F04C(&b) << 0x18) == 0) {
                a.v = b.v;
                result = func_080CF2BC(p, p + 0x98, b.v);
            }
        }
    }
    if (result != 0)
        func_08050B54(p + 0x80, result, 0, 0);
    else
        func_08050B54(p + 0x80, D_080FFAE0, 0, 0);
}
