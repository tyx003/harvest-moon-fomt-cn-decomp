#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800DC14(void *);
i8 func_0800DBF0(void *);
i32 func_0800FDF8(i32, i32);
i32 func_0800B580(i32, i32);
void func_08050B54(void *, void *, i32, i32);
i32 func_080CD994(void *, i32, i32);
u8 *func_080CE86C(void *, u8 *, u8 *, i32);
extern u8 D_080FFAC0[];

void func_0808EAA8(u8 *p, i32 n)
{
    void *result;
    u8 a, b, c;
    result = 0;
    if (n == 0) {
        void **slot = (void **)(p + 0xFC);
        if ((func_0800DC14(*slot) << 0x18) == 0) {
            u8 *f = p + 0x98;
            a = func_0800DBF0(*slot);
            result = func_080CE86C(p, f, &a, 1);
        }
    } else if (n != 9) {
        if (n <= 8) {
            i32 *bag = (i32 *)(p + 0x100);
            if ((func_0800DC14((void *)func_0800FDF8(*bag, func_080CD994(p, n, 0))) << 0x18) == 0) {
                u8 *f = p + 0x98;
                b = func_0800DBF0((void *)func_0800FDF8(*bag, func_080CD994(p, n, 0)));
                result = func_080CE86C(p, f, &b, 0);
            }
        } else {
            void *item = (void *)func_0800B580(*(i32 *)(p + 0x104),
                            func_080CD994(p, n, *(i32 *)(*(i32 *)(p + 0x94) + 0xBC)));
            if ((func_0800DC14(item) << 0x18) == 0) {
                u8 *f = p + 0x98;
                c = func_0800DBF0(item);
                result = func_080CE86C(p, f, &c, 0);
            }
        }
    }
    if (result != 0)
        func_08050B54(p + 0x80, result, 0, 0);
    else
        func_08050B54(p + 0x80, D_080FFAC0, 0, 0);
}
