/* HMcn semantic names: generated ABI aliases */
#define PlayerUiScriptCommands_Helper_FadeOutActiveBgm func_08016518
/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlayerFadeOut func_08008C00
#include "prelude.h"

i32 D_08008CD8(i32);
void SoundManager_PlayerFadeOut(i32,i32);
i32 PlayerUiScriptCommands_Helper_FadeOutActiveBgm(void *p) {
i32 q=*(i32 *)((u8 *)p+4)+0xBC;
i32 result;
if ((u8)D_08008CD8(q)) {SoundManager_PlayerFadeOut(q,5); result=1;}
else result=0;
return result;
}
