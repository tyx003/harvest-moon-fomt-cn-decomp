/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_Unresolved_08007CE0 func_08007CE0
#define TilePaletteManager_Unresolved_08007E2C func_08007E2C
#define TilePaletteManager_TileHandleSet_Acquire func_080083D8
#include "prelude.h"

/* 美版 sub_080083E4（0x080083E4, 116 B）；CN = US - 0xC。
 * 调用改名：sub_08007E38 -> func_08007E2C；sub_08007888 -> func_0800787C；
 *           sub_08007CEC -> func_08007CE0；sub_08007B68 -> func_08007B5C。 */

typedef struct {
    u8 *begin;
    u8 *end;
    u8 *pad0;
    u8 *pad1;
    u8 *cur;
} Vec;

i32 TilePaletteManager_TilePool_Construct(i32);
i32 TilePaletteManager_TilePool_AllocHandle(void *, i32);
i32 TilePaletteManager_Unresolved_08007CE0(i32, u32);
i32 TilePaletteManager_Unresolved_08007E2C(i32, u32);

void *TilePaletteManager_TileHandleSet_Acquire(void *arg0, Vec **arg1, i32 arg2) {
    Vec *v;
    u8 *end;
    u8 *cur;
    u8 *start;
    u8 *e;
    i32 result;

    if (*arg1 != NULL) {
        v = (Vec *)(arg2 * 0x14 + (i32)*arg1);
        end = v->end;
        cur = v->cur;
        if (cur != end) {
            start = cur;
        loop:
            e = cur;
            cur += 8;
            if (cur == end)
                cur = v->begin;
            if (TilePaletteManager_Unresolved_08007E2C((i32)e, *(u32 *)(e + 4)) == 1)
                goto found;
            if (cur != start)
                goto loop;
        }
    calls:
        TilePaletteManager_TilePool_Construct((i32)arg0);
        result = TilePaletteManager_Unresolved_08007CE0((i32)arg0, *(u32 *)(cur + 4));
        goto done;
    found:
        v->cur = cur;
        cur = e;
        goto calls;
    } else {
        TilePaletteManager_TilePool_Construct((i32)arg0);
        result = TilePaletteManager_TilePool_AllocHandle(arg0, arg2);
    }
done:
    *(i32 *)((u8 *)arg0 + 4) = result;
    return arg0;
}
