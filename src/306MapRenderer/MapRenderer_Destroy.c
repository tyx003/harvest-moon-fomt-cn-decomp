/* HMcn semantic names: generated ABI aliases */
#define IntrusiveTaskList_NodeDestroy func_080098B4
#include "prelude.h"
#undef EC

extern u32 D_080E7714[];
void func_08000608(void *);
void sub_08000628(void *);
void IntrusiveTaskList_NodeDestroy(void *object, i32 value);

void func_080A45A4(u8 *arg0, i32 arg1) {
    u32 r5;
    u32 **r4;
    u32 **r7;
    u8 *r8v;
    *(u32 **)(arg0 + 0x90) = D_080E7714;
    if (*(void **)(arg0 + 0x2C) != 0) {
        sub_08000628(*(void **)(arg0 + 0x2C));
    }
    r5 = 0;
    r7 = (u32 **)(arg0 + 0x1C);
    r8v = arg0 + 0x5C;
    r4 = (u32 **)(arg0 + 0x10);
    do {
        if (*r4 != 0) sub_08000628(*r4);
        r4++;
        r5++;
    } while (r5 <= 2);
    r5 = 0;
    r4 = r7;
    do {
        if (*r4 != 0) sub_08000628(*r4);
        r4++;
        r5++;
    } while (r5 <= 2);
    IntrusiveTaskList_NodeDestroy(r8v, 2);
    if (arg1 & 1) {
        func_08000608(arg0);
    }
}
