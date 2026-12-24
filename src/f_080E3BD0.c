/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_Unresolved_08007CE0 func_08007CE0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void TilePaletteManager_TilePool_ReleaseHandle(void *a, u32 b);
i32 TilePaletteManager_Unresolved_08007CE0(void *a, u32 b);

typedef struct { u32 w[8]; } Blk;

void *func_080E3BD0(void *dst, void *src) {
    u8 *d = dst;
    u8 *s = src;
    u8 *p;
    u8 *q;
    u8 *r;
    u8 *t;
    i32 i;
    i32 j;

    d[0] = s[0];
    d[1] = s[1];
    p = d + 4;
    i = 1;
    q = s + 4;
    do {
        *(Blk *)p = *(Blk *)q;
        p += 0x20;
        q += 0x20;
        i--;
    } while (i != -1);
    r = d + 0x44;
    j = 1;
    t = s + 0x44;
    do {
        if (t != r) {
            TilePaletteManager_TilePool_ReleaseHandle(r, *(u32 *)(r + 4));
            *(u32 *)(r + 4) = TilePaletteManager_Unresolved_08007CE0(r, *(u32 *)(t + 4));
        }
        r += 8;
        t += 8;
        j--;
    } while (j != -1);
    return d;
}
