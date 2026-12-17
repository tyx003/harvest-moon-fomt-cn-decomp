#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800F170(i32);
i32 func_080CEF10(u8 *, i32, i32);
i32 func_0800BA80(i32, i32);
i32 func_0800DFB4(i8 *);
i8 func_0800E038();
i32 func_0800E05C();
i32 func_0800F04C(i32 *);
i32 *func_0800FCBC(i32, i32);
i32 func_08050B54(u8 *, i32, i32, i32);
i32 func_080CD994(u8 *, i32, i32);
i32 func_080CF2BC(u8 *, i32, i32);

struct S { i32 a; i32 b; i8 c; };

void func_0808C434(u8 *arg0, i32 arg1) {
    struct S sp;
    i8 *p;
    i32 r7;
    i32 r6;
    i32 v;

    r7 = 0;
    r6 = (i32)(arg0 + 0x98);
    *(u8 *)r6 = 0;
    if (arg1 == 0) {
        v = (i32)(arg0 + 0xFC);
        if ((func_0800F170(*(i32 *)v) << 0x18) == 0) {
            r7 = func_080CEF10(arg0, r6, *(i32 *)v);
        }
    } else if (arg1 <= 8) {
        v = *(i32 *)(arg0 + 0x100);
        sp.a = *func_0800FCBC(v, func_080CD994(arg0, arg1, 0));
        if ((func_0800F04C(&sp.a) << 0x18) == 0) {
            sp.b = sp.a;
            r7 = func_080CF2BC(arg0, r6, sp.a);
        }
    } else {
        v = *(i32 *)(*(i32 *)(arg0 + 0x94) + 0xBC);
        r6 = (v <<= 3) + func_080CD994(arg0, arg1, 0);
        func_0800BA80(*(i32 *)(arg0 + 0x104), r6);
        if ((func_0800E05C() << 0x18) == 0) {
            func_0800BA80(*(i32 *)(arg0 + 0x104), r6);
            *(p = (i8 *)((u8 *)&sp + 8)) = func_0800E038();
            r7 = func_0800DFB4(p);
        }
    }
    if (r7 != 0) {
        func_08050B54(arg0 + 0x80, r7, 0, 0);
    } else {
        func_08050B54(arg0 + 0x80, 0x080FFA50, 0, 0);
    }
}
