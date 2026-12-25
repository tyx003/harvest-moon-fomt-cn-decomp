/* HMcn semantic names: generated ABI aliases */
#define PlayerUiScriptCommands_Helper_IsBgmPlayerActive func_08016560
/* HMcn semantic names: generated ABI aliases */
#define SoundManager_Unresolved_08008CD8 func_08008CD8
#include "prelude.h"

extern i32 SoundManager_Unresolved_08008CD8(void *);

i32 PlayerUiScriptCommands_Helper_IsBgmPlayerActive(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    return SoundManager_Unresolved_08008CD8((u8 *)p + 0xBC);
}
