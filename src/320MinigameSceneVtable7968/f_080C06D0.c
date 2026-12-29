/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetNewKeys func_080088D4
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

i32 SceneContext_InputGetNewKeys(void *);
void SoundManager_PlaySongById(void *, i32);

void func_080C06D0(void *arg0) {
    i32 *field;
    i32 r;
    if (!(SceneContext_InputGetNewKeys(arg0) & 8)) {
        return;
    }
    SoundManager_PlaySongById((u8 *)arg0 + 0x584, 0xB8);
    field = (i32 *)((u8 *)arg0 + 0x5A4);
    switch (*field) {
    case 0:
        r = 2;
        goto commons;
    case 1:
        *field = 3;
        *(u16 *)((u8 *)*(void **)((u8 *)arg0 + 0x4D8) + 0x10) = 0;
        return;
    case 3:
        *field = 1;
        *(u16 *)((u8 *)*(void **)((u8 *)arg0 + 0x4D8) + 0x10) = (u16)(*field << 8);
        return;
    case 2:
        r = 0;
    commons:
        *field = r;
        return;
    }
}
