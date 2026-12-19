#include "prelude.h"
#undef EC

typedef struct __attribute__((packed)) { u16 f0:6; u16 f1:3; u16 rest:7; } EE7CBits;
typedef struct { u8 pad[0x14]; EE7CBits bits; } EE7CObj;

extern i32 func_080D0688(i32, i32);
extern i32 func_080D099C();
extern void func_0809DE20(void *, i32);

void func_0809E884(EE7CObj *o) {
    u32 n;
    func_0809DE20(o, func_080D0688(func_080D099C(), 0x64));
    if ((*(u16 *)((u8 *)o + 0x14) & 0x1C0) != 0) {
        n = o->bits.f1;
        o->bits.f1 = n - 1;
    }
}
