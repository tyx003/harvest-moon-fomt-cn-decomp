/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Bitmap_FreeAligned func_0800784C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D6684(i32);
void TilePaletteManager_Bitmap_FreeAligned(i32);
void func_080D66C4(void *p);

void func_080D66A4(void *arg0) {
    u8 *p = arg0;
    func_080D6684((i32)p + 4);
    func_080D6684((i32)p + 0x40);
    {
        u8 v = 0;
        p[0] = 1;
        p[1] = v;
    }
}

void func_080D6D98(u8 *p, u32 flags, u32 mode);

void *func_080005D4(i32);
void func_080D30CC(void *a, i32 b, void *c);
typedef struct O { void **vt; i32 a, b, c; } O;
typedef struct F { O *p; i32 aux; O **ref; O *saved; } F;

O **func_080DB2E0(O **out, O *in);
