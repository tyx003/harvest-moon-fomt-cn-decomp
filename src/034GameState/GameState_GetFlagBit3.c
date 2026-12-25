/* HMcn semantic names: generated ABI aliases */
#define GameState_GetFlagBit3 func_08010E40
#include "prelude.h"

/* US sub_08010E74 (0x08010E74); CN = US - 0x34 */
u32 GameState_GetFlagBit3(u8 *arg0) {
    return (u32)(*arg0 << 0x1C) >> 0x1F;
}
