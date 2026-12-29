#include "prelude.h"
#include "gbaio.h"
#undef EC

i32 func_080D0706(i32, i32);

typedef struct {
    u32 pad[0x0D];
    i32 cur;
    i32 idx;
    struct { u32 w[8]; } ents[16];
} ObjD0C78;

void func_080D04B0(void) {
    ObjD0C78 *p = *(ObjD0C78 **)(MEM_IWRAM + 0x420);

    p->idx = func_080D0706(p->cur + 1, 0xA);
    p->ents[p->idx].w[0] = 0;
    p->cur = p->idx;
    *(void **)(MEM_IWRAM + 0x41C) = &p->ents[p->idx];
}
