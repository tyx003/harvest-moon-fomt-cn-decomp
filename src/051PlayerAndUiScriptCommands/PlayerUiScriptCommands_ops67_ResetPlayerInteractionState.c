/* HMcn semantic names: generated ABI aliases */
#define PlayerUiScriptCommands_ops67_ResetPlayerInteractionState func_08016B14
#include "prelude.h"

void sub_0800C240(void *arg0);

void sub_08012BC0(void *arg0, i16 arg1);

void sub_08014318(void *arg0);

extern u8 *D_0300040C;

void PlayerUiScriptCommands_ops67_ResetPlayerInteractionState(void) {
    u8 *p;
    u8 *q;
    p = D_0300040C;
    q = p + 0x36C;
    q[0] = 0;
    *(u32 *)(q + 4) = 0x234;
}
