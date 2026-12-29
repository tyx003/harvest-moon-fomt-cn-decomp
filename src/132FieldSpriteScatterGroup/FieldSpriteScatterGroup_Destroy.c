/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#include "prelude.h"

#define FieldSpriteScatterGroup_Destroy func_0803AE3C
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 TilePaletteManager_TilePool_ReleaseHandle(void *,i32);
i32 TilePaletteManager_Unresolved_080079F0(void *,i32);
i32 func_08000608(void *);
void func_080D30CC(void *,i32,void *);

void FieldSpriteScatterGroup_Destroy(u8 *p, i32 flags) {
    u8 *b1;
    u8 *end1;
    u8 *cur;
    u8 *b2;
    u8 *end2;
    u8 *q;
    u8 *ptr;
    void *obj = *(void **)p;
    void *table = *(void **)obj;
    func_080D30CC(obj, p[0xD4], *(void **)((u8 *)table + 0x4C));
    b1 = p + 0xE8;
    end1 = b1 + (*(i32 *)b1 * 0x1C + 4);
    cur = p + 0xEC;
    if (cur != end1) {
        do {
            cur += 0x1C;
        } while (cur != end1);
    }
    b2 = p + 4;
    end2 = b2 + (*(i32 *)b2 * 0x28 + 4);
    q = b2 + 4;
    if (q != end2) {
        do {
            ptr = q + 0x20;
            TilePaletteManager_TilePool_ReleaseHandle(ptr, *(i32 *)(ptr + 4));
            TilePaletteManager_Unresolved_080079F0(ptr, 2);
            q += 0x28;
        } while (q != end2);
    }
    if (flags & 1) func_08000608(p);
}
