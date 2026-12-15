#include "prelude.h"

i32 func_08014108(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    return ((i32 (*)(void *))*(void **)((u8 *)v + 0xA4))(q);
}
