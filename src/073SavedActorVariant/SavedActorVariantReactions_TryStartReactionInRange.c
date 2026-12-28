#define SavedActorVariantReactions_TryStartReactionInRange func_08021F84
#include "prelude.h"
/* ABI: func_08021DDC full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_08021DDC();
i32 func_08021E68(void *);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0809AC60(void *);
i32 func_0801FDAC(i32);
void func_0809B668(void *, void *);
void func_0809ADF4(void *);

typedef struct {u32 id:10;i32 x:16;i32 y:16;} __attribute__((packed,aligned(2))) Rec222;
void SavedActorVariantReactions_TryStartReactionInRange(void *obj, Rec222 *in) {
    u8 *o = obj;
    u8 *p = (void *)in;
    i32 sp0[2];
    i32 range, ex, ey, dx, dy, dist;

    if (in->id != *(u16 *)(o + 4))
        return;

    range = func_0801FDAC(func_0809AC60(*(void **)(o + 0x34)));

    ex = *(i16 *)(o + 0xA);
    dx = in->x - ex;
    ey = *(i16 *)(o + 0xE);
    dy = in->y - ey;

    dist = dx * dx + dy * dy;

    if (dist > range * range)
        return;

    sp0[0] = (u16)((func_0809AC60(*(void **)(o + 0x34)) * 0x3C0 >> 8) + 0x1E0);
    func_0809B668(*(void **)(o + 0x34), sp0);
    if (*(u8 *)(o + 0x3D) == 0)
        func_08021DDC(o, func_08021E68(o), *(u8 *)(o + 0x20));
    func_0809ADF4(*(void **)(o + 0x34));
}
