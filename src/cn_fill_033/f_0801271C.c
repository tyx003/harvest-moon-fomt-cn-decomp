#include "prelude.h"

extern void func_08050C18(void *);

void func_0801271C(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *x = *(void **)((u8 *)p + 0xAC);
    if (x) func_08050C18(x);
}
