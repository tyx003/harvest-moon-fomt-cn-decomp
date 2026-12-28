/* HMcn semantic names: generated ABI aliases */
#define SceneAudio_StartWorldBackgroundMusic func_080164EC
#include "prelude.h"

extern i32 _call_via_r1(void *object, void *function);
extern void D_08008B90(void *object, u16 value);

void SceneAudio_StartWorldBackgroundMusic(void *arg0) {
    u8 *p = *(u8 **)((u8 *)arg0 + 4);
    u8 *dest = p + 0xBC;
    u8 *obj = *(u8 **)(p + 0xA8);
    u32 *vt = *(u32 **)obj;

    D_08008B90(dest, (u16)_call_via_r1(obj, (void *)*(vt + 0x52)));
}
