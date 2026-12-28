/* HMcn semantic names: generated ABI aliases */
#define FieldSceneUtilities_GetSceneDmaTransferQueue func_0801D8D8
#define StateScriptCommands_GetSceneDmaTransferQueue func_08014560
#include "prelude.h"

extern i32 StateScriptCommands_GetSceneDmaTransferQueue(i32);

i32 FieldSceneUtilities_GetSceneDmaTransferQueue(void *arg0) {
    return StateScriptCommands_GetSceneDmaTransferQueue(*(i32 *)((u8 *)arg0 + 0x1054));
}
