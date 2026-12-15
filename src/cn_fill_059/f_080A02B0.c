#include "prelude.h"
#undef EC

void *func_080A02B0(u8 *object, i32 index) {
    u8 *p;
    switch (index) {
    default: p = NULL; break;
    case 3: p = object + 0x98; break;
    case 12: p = object + 0x154; break;
    case 19: p = object + 0x1E4; break;
    case 21: p = object + 0x210; break;
    case 25: p = object + 0x264; break;
    case 31: p = object + 0x2E4; break;
    }
    return p;
}
