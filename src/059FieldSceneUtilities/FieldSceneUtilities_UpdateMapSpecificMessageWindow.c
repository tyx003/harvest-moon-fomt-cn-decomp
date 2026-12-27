/* HMcn semantic names: generated ABI aliases */
#define FieldSceneUtilities_UpdateMapSpecificMessageWindow func_0801EEE0
#include "prelude.h"

typedef struct __attribute__((packed)) { u8 value; u8 empty[0]; } WindowFlag;
void *__builtin_new(u32);
i32 D_0800BEF4(void *);
u8 D_0800BFA4(void *);
i32 GetSeason(void *);
void *sub_080A4A30(void *, i32, i32, void *, i32, i32, WindowFlag);
static inline void DestroyWindow(void *window) { if (window) ((void (*)(void *, i32))(*(void ***)((u8 *)window + 36))[2])(window, 3); }
static inline void SetWindowSlot(void **slot, void *window) { if (window != *slot) DestroyWindow(*slot); *slot = window; }

/* Overworld scene setup: rebuild the map-dependent message window owned at
 * scene+0x105C (clearing latch byte scene+0x1060 first).  The current map id
 * comes from vtable slot 5 (sub_0801FD6C, word0 of the bank at scene+4); on
 * maps 10, 18, 27, 29 and 39 a fresh 64-byte window (sub_080A4A30, text
 * source = scene+0xE44 from vtable slot 24, kind 2/27) is constructed into the
 * slot.  `variant` picks the message text: map 29 only when the 2-bit field at
 * save+0x1F4 (D_0800BEF4) is 2, then bit 1 of save+0x1F8 (D_0800BFA4);
 * map 18 uses bit 7 of save byte +3; map 39 bit 0 of save byte +4; maps 10
 * and 27 use season 3, winter (GetSeason on save+0x10). */
void FieldSceneUtilities_UpdateMapSpecificMessageWindow(u8 *scene)
{
    i32 variant;
    void **windowSlot;
    void *zero;
    void *allocated;
    void *result;

    i32 textSource;
    scene[0x1060] = 0;
    windowSlot = (void **)(scene + 0x105C); zero = 0; SetWindowSlot(windowSlot, zero);
    switch (((i32 (*)(void *))(*(void ***)scene)[5])(scene)) {
    case 29:
        if (D_0800BEF4(*(u8 **)(scene + 0x1038) + 500) != 2) break;
        variant = D_0800BFA4(*(u8 **)(scene + 0x1038) + 500) != 0; goto create;
    case 18:
        variant = (*(u8 **)(scene + 0x1038))[3] >> 7; goto create;
    case 39:
        variant = ((u32)(*(u8 **)(scene + 0x1038))[4] << 31) >> 31; goto create;
    case 10: case 27:
        variant = GetSeason(*(u8 **)(scene + 0x1038) + 16) == 3;
    create:
        allocated = __builtin_new(64);
        textSource = ((i32 (*)(void *))(*(void ***)scene)[24])(scene);
        SetWindowSlot((void **)(scene + 0x105C), sub_080A4A30(allocated, textSource, variant, scene, 2, 27, (WindowFlag){0}));
        break;
    }
}
