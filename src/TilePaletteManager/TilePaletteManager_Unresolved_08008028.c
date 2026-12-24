/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_08007EB0 func_08007EB0
#define TilePaletteManager_Unresolved_08008028 func_08008028
#include "prelude.h"

/* 美版 sub_08008034（0x08008034, 126 B）；CN = US - 0xC。
 * 调用改名：sub_080D75B4 -> func_080D6D20；sub_08007EBC -> func_08007EB0。 */

i32 TilePaletteManager_Unresolved_08007EB0(void *);
i32 func_080D6D20(u8 *, u32);

i32 TilePaletteManager_Unresolved_08008028(u8 *p, u32 arg) {
    u8 *slot;
    u32 r;
    i32 ok;
    i32 i;

    if (arg <= 9) {
        for (i = 0, slot = p + 4; i <= 1;) {
            if (*slot == 0) {
                r = func_080D6D20(slot, arg);
                ok = 0;
                if (r <= 0x1FF)
                    ok = 1;
                if (ok != 0) {
                    p[1] = 0;
                    {
                        u32 v = 0;
                        if (p[4] != 0)
                            v = (0u - (u32)p[0x80]) >> 31;
                        p[0] = (u8)v;
                    }
                    return (i << 9) | (i32)r;
                }
            }
            slot += 0x7C;
            i++;
        }
    } else if (arg == 10 && p[1] != 0) {
        TilePaletteManager_Unresolved_08007EB0(p);
        return 0;
    }
    return 0x400;
}
