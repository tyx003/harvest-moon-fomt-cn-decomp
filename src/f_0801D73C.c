#include "prelude.h"

extern void func_080129F4(i32, i32, i32);

void func_0801D73C(void *arg0, i32 a, i32 b) {
    func_080129F4(*(i32 *)((u8 *)arg0 + 0x1054), a, b);
}
