/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Bitmap_AllocateAligned func_080077E4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 TilePaletteManager_Bitmap_AllocateAligned(i32 *, u32);
extern void func_080D6650(void *);
i32 func_080D6B9C(u8 *p, u32 arg) {
    i32 *slot;
    i32 i;
    u32 r;
    i32 check;
    i32 ok;
    u8 empty;
    i32 test;
    i32 v;
    if (arg <= 5) {
        for (i=0, slot=(i32 *)(p+4); i<=1; ) {
            test = 0;
            if (*slot + 1 == 0) test = 1;
            empty = test;
            if (test == 0) {
                r = TilePaletteManager_Bitmap_AllocateAligned(slot,arg);
                check = 0;
                if (r <= 31) check = 1;
                if (check != 0) {
                    p[1] = empty;
                    v = 0;
                    ok = 0;
                    if (*(i32 *)(p+4)+1 == 0) ok=1;
                    if (ok != 0) {
                        ok = 0;
                        if (*(i32 *)(p+8)+1 == 0) ok=1;
                        if (ok != 0) v=1;
                    }
                    p[0] = v;
                    return (i<<5)|r;
                }
            }
            slot++;
            i++;
        }
    } else if (arg == 6 && p[1] != 0) {
        func_080D6650(p);
        return 0;
    }
    return 0x40;
}
