#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800F370(i32);
void func_080CB8C4(i32);
i32 func_080CD994(void *, i32, i32);
void func_0800FCC4(void *, i32, i32);
void func_080CB270(i32, i32);
i32 func_0800BA80(i32, i32);
void func_0800DFF0(void *);
void func_080D314C(i32, void *, i32);
void func_080CC5FC(i32, i32);

void func_0808E19C(void *arg0, i32 arg1) {
    i32 sp0;
    if (arg1 == 0) {
        func_0800F370(*(i32 *)((u8 *)arg0 + 0xFC));
        func_080CB8C4(*(i32 *)((u8 *)arg0 + 0x78));
    } else if (arg1 <= 8) {
        i32 t = *(i32 *)((u8 *)arg0 + 0x100);
        func_0800FCC4(&sp0, t, func_080CD994(arg0, arg1, 0));
        func_080CB270(*(i32 *)((u8 *)arg0 + 0x78), func_080CD994(arg0, arg1, 0));
    } else {
        i32 t, t1, t2;
        t2 = *(i32 *)(*(u8 **)((u8 *)arg0 + 0x94) + 0xBC);
        t1 = func_080CD994(arg0, arg1, t2);
        t = func_0800BA80(*(i32 *)((u8 *)arg0 + 0x104), t1);
        func_0800DFF0(&sp0);
        func_080D314C(t, &sp0, 2);
        func_080CC5FC(*(i32 *)((u8 *)arg0 + 0x7C), func_080CD994(arg0, arg1, 0));
    }
}
