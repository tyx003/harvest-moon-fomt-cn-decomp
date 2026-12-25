/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#include "prelude.h"

/* 美版 sub_08007728（0x08007728, 90 B）；CN = US - 0xC。
 * 调用改名按 ROM bl 顺序：
 *   sub_080073F4 -> func_080073E8
 *   sub_08007198 -> func_0800718C
 *   sub_080D0290 -> func_080CFAE4
 *   func_08000608 -> func_08000608 */

i32 TilePaletteManager_PalettePool_ReleaseHandle(void *, i32);
i32 TilePaletteManager_PalettePool_Release(void *, i32);
void *func_080CFAE4(void *);
i32 func_08000608(void *);

typedef struct {
    u32 a, b;
} Entry;
typedef struct {
    Entry *begin, *end;
} Vec;

void TilePaletteManager_PaletteHandleSet_Destroy(Vec **arg0, i32 flags) {
    if (*arg0) {
        Vec *v = *arg0;
        Entry *end = v->end;
        Entry *e = v->begin;
        while (e != end) {
            TilePaletteManager_PalettePool_ReleaseHandle(e, e->b);
            TilePaletteManager_PalettePool_Release(e, 2);
            e++;
        }
        if (v->begin)
            func_080CFAE4(v->begin);
        func_08000608(v);
    }
    if (flags & 1)
        func_08000608(arg0);
}
