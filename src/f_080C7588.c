#include "prelude.h"
#undef EC

void sub_080098C0(void);

void sub_080E4284(void);

extern u16 D_08107D9E[];
typedef struct { u8 pad[0x984]; i32 value; } Holder984;

u16 func_080C7588(Holder984 *p) {
    return D_08107D9E[p->value];
}

typedef struct { u8 pad[0xB]; u8 lo; u8 hi; } SplitBytes;

u32 sub_0803BEB0(SplitBytes **pp);

typedef struct {
    u8 pad[0x1C];
    i32 f1C;
    i32 f20;
    u8 f24;
    u8 f25;
} Obj380AC;

void sub_08038100(Obj380AC *p, u8 v);
