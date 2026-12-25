/* HMcn semantic names: generated ABI aliases */
#define GameState_GetFlagBit1 func_08010E30
#include "prelude.h"

/* US sub_08010E64 (0x08010E64); CN = US - 0x34 */
u32 GameState_GetFlagBit1(u8 *arg0) {
    return (u32)(*arg0 << 0x1E) >> 0x1F;
}
