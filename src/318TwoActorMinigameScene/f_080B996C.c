#include "prelude.h"
#undef EC

typedef struct {
    u8 pad[0x6C];
    u32 a[2];
    u32 b[2];
} O9F;

u32 func_080D099C(void);
void func_080B9940(O9F *obj, i32 i);

void func_080B996C(O9F *obj, i32 i) {
    O9F *o = obj;
    u32 v;
    o->a[(u8)i << 4] = 4;
    v = (func_080D099C() & 0xFFFF) >> 14;
    o->b[(u8)i << 4] = v;
}
