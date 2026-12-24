/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlayerStop func_08008BE8
#include "prelude.h"

extern void SoundManager_PlayerStop(void *);

void func_08012324(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    SoundManager_PlayerStop((u8 *)p + 0xBC);
}
