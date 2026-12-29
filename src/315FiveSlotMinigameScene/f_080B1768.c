/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_GetDisplayRegs func_08008920
#define SoundManager_PlaySongById func_08008B74
#include "prelude.h"
#undef EC

void func_080B2F10(u8 *p);

i32 SceneContext_UpdateFrame(void *);
i16 *SceneContext_GetDisplayRegs();
i32 SoundManager_PlaySongById(void *, i32);
i32 func_080AF24C(void *);

void func_080B1768(u8 *p) {
    volatile i16 temp;
    i16 *q;
    i32 count = 0;
    q = SceneContext_GetDisplayRegs();
    temp = 0x1640;
    *q = 0x1640;
    func_080AF24C(p);
    SoundManager_PlaySongById(p + 0x814, 0xBB);
    if (*(i32 *)(p + 0x838) == 2) {
        do {
            SceneContext_UpdateFrame(p);
            func_080AF24C(p);
            count++;
            if (count > 120) {
                *(i32 *)(p + 0x838) = 3;
            }
        } while (*(i32 *)(p + 0x838) == 2);
    }
}

void func_080B03A4(u8 *p);
