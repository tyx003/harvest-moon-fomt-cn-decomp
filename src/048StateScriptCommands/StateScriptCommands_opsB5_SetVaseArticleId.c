/* HMcn semantic names: generated ABI aliases */
#define StateScriptCommands_opsB5_SetVaseArticleId func_08014584
#include "prelude.h"

void StateScriptCommands_opsB5_SetVaseArticleId(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    ((i32 (*)(void *, i32))*(void **)((u8 *)v + 340))(q, arg1);
}
