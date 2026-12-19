#include "prelude.h"

extern void func_08008BE8(void *);

void func_08012324(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    func_08008BE8((u8 *)p + 0xBC);
}
