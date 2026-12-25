/* HMcn semantic names: generated ABI aliases */
#define GameState_GetFlagBit0 func_08010E28
#include "prelude.h"

/* US sub_08010E5C (0x08010E5C); CN = US - 0x34 */
u32 GameState_GetFlagBit0(u8 *arg0) {
    return (u32)(*arg0 << 0x1F) >> 0x1F;
}
