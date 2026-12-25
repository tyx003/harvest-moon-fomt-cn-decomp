/* HMcn semantic names: generated ABI aliases */
#define FarmHouseDecorationSelection_IsPendingReady func_08011504
#include "prelude.h"

i32 FarmHouseDecorationSelection_IsPendingReady(u8 *arg0) {
    return (*(u32 *)(arg0 + 4) != 16 && arg0[8] == 0) ? 1 : 0;
}
