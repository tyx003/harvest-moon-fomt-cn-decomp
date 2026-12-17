#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void func_0800F370(i32);
extern void func_080CB8C4(i32);
extern i32 func_080CD994(void *, i32, i32);
extern void func_0800FCC4(i32 *, i32, i32);
extern void func_080CB270(i32, i32);
extern void *func_0800B7EC(i32, i32);
extern void func_0800DE48(i32 *);
extern void func_080CC5FC(i32, i32);

void func_0808A000(void *arg0, i32 arg1) {
 i32 sp0;
    if (arg1 == 0) {
        func_0800F370(*(i32 *)((u8 *)arg0 + 0xFC));
        func_080CB8C4(*(i32 *)((u8 *)arg0 + 0x78));
    } else if (arg1 <= 8) {
        i32 r4;
        r4 = *(i32 *)((u8 *)arg0 + 0x100);
        func_0800FCC4(&sp0, r4, func_080CD994(arg0, arg1, 0));
        r4 = *(i32 *)((u8 *)arg0 + 0x78);
        func_080CB270(r4, func_080CD994(arg0, arg1, 0));
    } else {
        i32 r2;
        i32 res;
        void *p;
        i32 r4;
        r2 = *(i32 *)((u8 *)*(void **)((u8 *)arg0 + 0x94) + 0xBC);
        res = func_080CD994(arg0, arg1, r2);
        p = func_0800B7EC(*(i32 *)((u8 *)arg0 + 0x104), res);
        func_0800DE48(&sp0);
        *(i32 *)p = sp0;
        r4 = *(i32 *)((u8 *)arg0 + 0x7C);
        func_080CC5FC(r4, func_080CD994(arg0, arg1, 0));
    }
}
