#include "prelude.h"

extern void func_08050BE8(void *);

void func_0801265C(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *x = *(void **)((u8 *)p + 0xAC);
    if (x) func_08050BE8(x);
}
