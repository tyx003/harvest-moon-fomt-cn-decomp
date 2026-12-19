#include "prelude.h"

void func_08011548(u8 *arg0) {
    if (*(u32 *)arg0 != 16 && *(u32 *)(arg0 + 4) != 16 && arg0[8] != 0) {
        arg0[8] = (u8)(arg0[8] - 1);
    }
}
