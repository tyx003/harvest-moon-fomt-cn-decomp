#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800F170(i32);
i32 func_080CEF10(u8 *, i32, i32);
i32 func_0800B7EC(i32, i32);
i32 func_0800DDB4(i32 *);
i32 func_0800DE98(i32 *, i32);
i32 func_0800DEBC();
i32 func_0800F04C(i32 *);
i32 *func_0800FCBC(i32, i32);
i32 func_08050B54(u8 *, i32, i32, i32);
i32 func_080CD994(u8 *, i32, i32);
i32 func_080CF2BC(u8 *, i32, i32);

void func_080880EC(u8 *arg0, i32 arg1) {
    i32 sp[2];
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
        sp[0] = *func_0800FCBC(v, func_080CD994(arg0, arg1, 0));
        if ((func_0800F04C(sp) << 0x18) == 0) {
            sp[1] = sp[0];
            r7 = func_080CF2BC(arg0, r6, sp[0]);
        }
    } else {
        v = *(i32 *)(*(i32 *)(arg0 + 0x94) + 0xBC);
        r6 = (v <<= 3) + func_080CD994(arg0, arg1, 0);
        func_0800B7EC(*(i32 *)(arg0 + 0x104), r6);
        if ((func_0800DEBC() << 0x18) == 0) {
            func_0800DE98(sp, func_0800B7EC(*(i32 *)(arg0 + 0x104), r6));
            r7 = func_0800DDB4(sp);
        }
    }
    if (r7 != 0) {
        func_08050B54(arg0 + 0x80, r7, 0, 0);
    } else {
        func_08050B54(arg0 + 0x80, 0x080FF9B0, 0, 0);
    }
}
