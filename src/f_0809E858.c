#include "prelude.h"

typedef struct __attribute__((packed)) {
    u16 f0 : 6;
    u16 f1 : 3;
    u16 rest : 7;
} EE50Bits;

typedef struct {
    u8 pad[0x14];
    EE50Bits bits;
} EE50Obj;

void func_0809E858(EE50Obj *p, i32 a, i32 b) {
    p->bits.f0 = a;
    p->bits.f1 = b;
}

i32 func_0809E73C(void *p);

u32 func_0809E718(void *p);
