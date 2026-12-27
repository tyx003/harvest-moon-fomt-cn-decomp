#define SavedActorReactions_TryStartReactionInRange func_080211D8
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 id:10;i32 x:16;i32 y:16;} __attribute__((packed,aligned(2))) Record;
u32 func_0809AC60(void *);
i32 func_0801FDAC(i32);
void func_0809B58C(void *, void *);
void func_0809ADF4(void *);
void func_08021054(void *);
i32 func_080D0692(i32, i32);
i32 func_08020FF8(void *);
i32 func_08020F78(void *, i32, u8);

void SavedActorReactions_TryStartReactionInRange(void *obj, Record *in) {
    u8 *o = obj;
    Record *p = in;
    i32 sp0[2];
    i32 t, range, ex, ey, dx, dy, dist;

    if (p->id != *(u16 *)(o + 4))
        return;

    if (*(i32 *)(*(u8 **)(o + 0x34) + 0x20) == 5)
        return;

    t = func_0809AC60(*(void **)(o + 0x34));
    range = func_0801FDAC(t);

    ex = *(i16 *)(o + 0xA);
    dx = p->x - ex;
    ey = *(i16 *)(o + 0xE);
    dy = p->y - ey;

    dist = dx * dx;
    dist += dy * dy;

    if (dist > range * range)
        return;

    if (*(i32 *)(*(u8 **)(o + 0x34) + 0x20) == 5)
        func_08021054(o);

    sp0[0] = (u16)(func_080D0692(t * 0x3C0, 0xFB) + 0x1E0);
    func_0809B58C(*(void **)(o + 0x34), sp0);
    if (*(u8 *)(o + 0x40) == 0)
        func_08020F78(o, func_08020FF8(o), *(u8 *)(o + 0x20));
    func_0809ADF4(*(void **)(o + 0x34));
}
