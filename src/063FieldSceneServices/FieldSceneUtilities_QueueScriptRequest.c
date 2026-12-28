/* HMcn semantic names: generated ABI aliases */
#define FieldSceneUtilities_QueueScriptRequest func_0801D73C
#define FieldScriptCommands_EnqueueScriptRequest func_080129F4
#include "prelude.h"

extern void FieldScriptCommands_EnqueueScriptRequest(i32, i32, i32);

void FieldSceneUtilities_QueueScriptRequest(void *arg0, i32 a, i32 b) {
    FieldScriptCommands_EnqueueScriptRequest(*(i32 *)((u8 *)arg0 + 0x1054), a, b);
}
