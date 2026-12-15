#include "prelude.h"
#undef EC

static inline void **slots(void *p) { return (void **)((u8 *)p + 8); }
void *func_080AD574(void *p, i32 i) {
    void **slot = slots(p) + i;
    return *slot;
}

void sub_0801FCFC(i8 *p);

i32 sub_0801FCF4(void *p, i32 i);

i32 sub_0801FCF0(void *p, i32 i);
