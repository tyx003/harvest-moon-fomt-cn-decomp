/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_RetainHandle func_08007464
#define TilePaletteManager_PalettePool_GetHandleRefCount func_08007518
#define TilePaletteManager_PaletteHandleSet_Acquire func_08007778
#include "prelude.h"

/* 美版 sub_08007784（0x08007784, 106 B）；CN = US - 0xC。
 * 调用改名：sub_08007524 -> func_08007518；EnsureHandlePoolAllocated -> func_08007130；
 *           sub_08007470 -> func_08007464；AllocHandle -> func_08007374 */

i32 TilePaletteManager_PalettePool_Construct(i32);
i32 TilePaletteManager_PalettePool_AllocHandle(void *);
i32 TilePaletteManager_PalettePool_RetainHandle(i32, u32);
i32 TilePaletteManager_PalettePool_GetHandleRefCount(i32, u32);

typedef struct {
    u8 *begin;
    u8 *end;
    u8 *pad0;
    u8 *pad1;
    u8 *cur;
} Vec;

void *TilePaletteManager_PaletteHandleSet_Acquire(void *arg0, Vec **arg1) {
    u8 *obj;
    Vec *v;
    u8 *end;
    u8 *cur;
    u8 *start;
    u8 *e;
    i32 result;

    obj = arg0;
    if (*arg1 != NULL) {
        v = *arg1;
        end = v->end;
        cur = v->cur;
        if (cur != end) {
            start = cur;
        loop:
            e = cur;
            cur += 8;
            if (cur == end)
                cur = v->begin;
            if (TilePaletteManager_PalettePool_GetHandleRefCount((i32)e, *(u32 *)(e + 4)) == 1)
                goto found;
            if (cur != start)
                goto loop;
        }
    calls:
        TilePaletteManager_PalettePool_Construct((i32)obj);
        result = TilePaletteManager_PalettePool_RetainHandle((i32)obj, *(u32 *)(cur + 4));
        goto done;
    found:
        v->cur = cur;
        cur = e;
        goto calls;
    } else {
        TilePaletteManager_PalettePool_Construct((i32)obj);
        result = TilePaletteManager_PalettePool_AllocHandle(obj);
    }
done:
    *(i32 *)(obj + 4) = result;
    return obj;
}
