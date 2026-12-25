/* HMcn semantic names: generated ABI aliases */
#define GameState_GetField6_B func_08010EF4
#include "prelude.h"

/* US sub_08010F28 (0x08010F28); CN = US - 0x34 */
u32 GameState_GetField6_B(void *arg0) {
    return (u32)(*(u16 *)((u8 *)arg0 + 2) << 0x17) >> 0x19;
}
