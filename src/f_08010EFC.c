#include "prelude.h"

/* US sub_08010F30 (0x08010F30); CN = US - 0x34 */
u32 func_08010EFC(void *arg0) {
    return (u32)(*(u8 *)((u8 *)arg0 + 3) << 0x19) >> 0x1A;
}
