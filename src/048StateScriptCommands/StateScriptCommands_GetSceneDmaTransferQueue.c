/* HMcn semantic names: generated ABI aliases */
#define StateScriptCommands_GetSceneDmaTransferQueue func_08014560
#include "prelude.h"

/* 033 尾部小缝隙 0x08014560（6 B）：`ldr r0,[r0,#4]; adds r0,#0xD0; bx lr`。
 * 美版 build.json 未单列（0x08014594 落在 sub_08014564 内）。 */

u32 StateScriptCommands_GetSceneDmaTransferQueue(void *arg0) {
    return *(u32 *)((u8 *)arg0 + 4) + 0xD0;
}
