/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Bitmap_FreeAligned func_0800784C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void TilePaletteManager_Bitmap_FreeAligned(void *word, u32 bit, u32 mode);
void func_080D66C4(void *p);

void func_080D6D98(u8 *p, u32 flags, u32 mode) {
    if (mode <= 5) {
        u32 m = flags & 0x20;
        u8 *sub = p + 4;
        u8 *tgt = sub;
        if (m) tgt = sub + 4;
        TilePaletteManager_Bitmap_FreeAligned(tgt, flags, mode);
        p[0] = 0;
        {
            i32 res = 0;
            i32 v = 0;
            if (*(i32 *)(p + 4) == 0) v = 1;
            if (v != 0) {
                v = 0;
                if (*(i32 *)(p + 8) == 0) v = 1;
                if (v != 0) res = 1;
            }
            p[1] = res;
        }
        return;
    }
    if (mode == 6) func_080D66C4(p);
}
