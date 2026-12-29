/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#include "prelude.h"
#undef EC

i32 TilePaletteManager_TilePool_ReleaseHandle(void *, i32);
i32 TilePaletteManager_Unresolved_080079F0(void *, i32);
i32 func_08000608(void *);
void func_080D30CC(void *, i32, void *);

void func_080AAD1C(u8 *p, i32 flags) {
    u8 *q;
    u8 *a;
    u8 *it;
    u8 *cur;
    void *obj = *(void **)p;
    void *table;
    void *vt;
    if (obj != NULL) {
        q = (u8 *)obj;
        table = *(void **)obj;
        vt = *(void **)table;
        a = q + 0x350;
        func_080D30CC(table, *(u8 *)(q + 0x354), *(void **)((u8 *)vt + 0x4C));
        if (q + 8 != NULL) {
            it = a;
            for (;;) {
                if (q + 8 == it) break;
                it -= 0x54;
                if (it + 0x44 != NULL) {
                    cur = it + 0x44 + 0x10;
                    for (;;) {
                        if (it + 0x44 == cur) break;
                        cur -= 8;
                        TilePaletteManager_TilePool_ReleaseHandle(cur, *(i32 *)(cur + 4));
                        TilePaletteManager_Unresolved_080079F0(cur, 2);
                    }
                }
            }
        }
        func_08000608(q);
    }
    if (flags & 1) {
        func_08000608(p);
    }
}
