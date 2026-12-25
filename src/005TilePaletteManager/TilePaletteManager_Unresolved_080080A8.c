/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_Bitmap_FreeAligned func_0800784C
#define TilePaletteManager_Unresolved_08007EB0 func_08007EB0
#define TilePaletteManager_Unresolved_08007ED0 func_08007ED0
#define TilePaletteManager_Unresolved_080080A8 func_080080A8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D66A4(void *arg0);
void func_080D6E78(void *arg0, u32 flags, u32 mode);
void TilePaletteManager_Unresolved_08007ED0(void *p);

void TilePaletteManager_Unresolved_08007EB0(void *arg0);

void TilePaletteManager_Unresolved_080080A8(u8 *p, u32 flags, u32 mode) {
    if (mode <= 9) {
        u32 m = flags & 0x200;
        u8 *sub = p + 4;
        u8 *tgt = sub;
        if (m) tgt = (u8 *)((u32)p + 0x80);
        func_080D6E78(tgt, flags, mode);
        p[0] = 0;
        {
            u32 v = 0;
            if (sub[1]) {
                i32 a = (i32)p + 0x80;
                v = (u32)(-(i32)*(u8 *)(a + 1)) >> 31;
            }
            p[1] = v;
        }
        return;
    }
    if (mode == 10) TilePaletteManager_Unresolved_08007ED0(p);
}

void TilePaletteManager_Bitmap_FreeAligned(i32 *arg0, i32 arg1, u32 arg2);

void TilePaletteManager_PalettePool_ReleaseHandle(void *entry, void *payload);
void sub_08007198(void *entry, i32 mode);
void func_080CFAE4(void *p);
void func_08000608(void *p);

typedef struct { void *begin; void *end; u8 pad[4]; } Vec;
typedef struct { void *a; void *b; } Ent;

void TilePaletteManager_PaletteHandleSet_Destroy(Vec **arg0, i32 flags);
