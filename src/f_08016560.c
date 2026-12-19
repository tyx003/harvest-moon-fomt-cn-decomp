#include "prelude.h"

extern i32 func_08008CD8(void *);

i32 func_08016560(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    return func_08008CD8((u8 *)p + 0xBC);
}
