#include "prelude.h"
#undef EC

/* identical to sub_0801FD08 (matched), with its names changed by decomp.wtf */
static inline void **slots(void *p) { return (void **)((u8 *)p + 8); }
void *func_080AD580(void *p, i32 i) {
    void **slot = slots(p) + i;
    return *slot;
}

void sub_0801FCFC(i8 *p);

i32 sub_0801FCF4(void *p, i32 i);

i32 sub_0801FCF0(void *p, i32 i);
