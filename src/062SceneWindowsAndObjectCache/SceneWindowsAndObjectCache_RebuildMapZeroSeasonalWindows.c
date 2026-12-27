/* HMcn semantic names: generated ABI aliases */
#define SceneWindowsAndObjectCache_RebuildMapZeroSeasonalWindows func_0801F3A8
#include "prelude.h"

typedef struct { i32 kind; i32 id; u8 flag; } WindowArgs; /* trailing args of sub_080A4A30 */
void *__builtin_new(i32);   /* operator new */
i32 GetSeason(i32);     /* season decoder: 2-bit field, 3 = winter */
void *sub_080A4A30(void *, void *, i32, void *, WindowArgs); /* window ctor: (mem, resource, variant, owner, {kind, id, flag}) */
i32 _call_via_r1(void *, void *); /* _call_via_r1: virtual call, here map-id getter = vtable slot 5 */
void _call_via_r2(void *, i32, void *); /* _call_via_r2: virtual deleting dtor, vtable slot 2, in_chrg 3 */
static inline void replace_window(void **slot, void *win)
{
    void *old = *slot;
    if (win != old && old != 0) {
        _call_via_r2(old, 3, *(void **)(*(u8 **)((u8 *)old + 0x24) + 8));
    }
    *slot = win;
}
/* Map-0 scene window management: release the two windows owned at scene+0x106C
 * and scene+0x1070, then -- only while the virtual map-id getter (vtable slot
 * 5) reports map 0 -- rebuild both from the embedded window resource at
 * scene+0xF04 (kind 3, message id 30), taking the winter variant (flag 1) when
 * the season decoded from *(scene+0x1038)+0x10 is winter (3). */
void SceneWindowsAndObjectCache_RebuildMapZeroSeasonalWindows(u8 *scene)
{
    i32 season;
    u8 *src;
    u8 zeroByte;
    i32 unused;
    i32 mapId;
    do{do{replace_window((void **)(scene + 0x106C), 0);}while(0);}while(0);
    do{do{replace_window((void **)(scene + 0x1070), 0);}while(0);}while(0);
    mapId = _call_via_r1(scene, *(void **)(*(u8 **)scene + 0x14));
    if (mapId != 0)
        return;
    season = GetSeason(*(i32 *)(scene + 0x1038) + 0x10);
    if (season != 3) {
        replace_window((void **)(scene + 0x106C), sub_080A4A30(__builtin_new(0x40), src = scene + 0xF04, 0, scene, (WindowArgs){3, 0x1E, mapId}));
        do{do{replace_window((void **)(scene + 0x1070), sub_080A4A30(__builtin_new(0x40), src, 0, scene, (WindowArgs){3, 0x1E, (zeroByte = 0, zeroByte)}));}while(0);}while(0);
    } else {
        replace_window((void **)(scene + 0x106C), sub_080A4A30(__builtin_new(0x40), src = scene + 0xF04, 1, scene, (WindowArgs){season, 0x1E, mapId}));
        replace_window((void **)(scene + 0x1070), sub_080A4A30(__builtin_new(0x40), src, 1, scene, (WindowArgs){3, 0x1E, (zeroByte = 0, zeroByte)}));
    }
}
