#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E5A20[];
void func_08000608(void *object);
void func_080A41EC(void *object, i32 arg);
void func_080D30CC(void *object, i32 flags, void *arg);

void func_080DC564(u8 *arg0, i32 arg1) {
    u8 *t1, *h1, *e1, *i1;
    u8 *t2, *h2, *e2, *i2;
    u8 *t3, *t4;

    t1 = *(u8 **)(arg0 + 0x14);
    if (t1 != NULL) {
        h1 = t1;
        e1 = h1 + ((*(u32 *)h1) * 0x50 + 4);
        i1 = h1 + 4;
        if (i1 != e1) {
            do {
                func_080A41EC(i1, 2);
                i1 += 0x50;
            } while (i1 != e1);
        }
        func_08000608(h1);
    }
    t2 = *(u8 **)(arg0 + 0x10);
    if (t2 != NULL) {
        h2 = t2;
        e2 = h2 + ((*(u32 *)h2) * 0x40 + 4);
        i2 = h2 + 4;
        if (i2 != e2) {
            do {
                func_080D30CC(i2, 2, *(void **)(*(u8 **)(i2 + 0x24) + 8));
                i2 += 0x40;
            } while (i2 != e2);
        }
        func_08000608(h2);
    }
    t3 = *(u8 **)(arg0 + 0xC);
    if (t3 != NULL) {
        func_080A41EC(t3, 2);
        func_08000608(t3);
    }
    t4 = *(u8 **)(arg0 + 8);
    if (t4 != NULL) {
        func_080A41EC(t4, 2);
        func_08000608(t4);
    }
    *(u32 *)(arg0 + 4) = (u32)D_080E5A20;
    if (arg1 & 1) {
        func_08000608(arg0);
    }
}
