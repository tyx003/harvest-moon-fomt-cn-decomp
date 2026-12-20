#include "prelude.h"
/* ABI: func_08020F78 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_08020F78();
i32 func_08020FF8(void *);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 x, y; } PairBB;
typedef struct { u32 id:10; i32 x:16; i32 y:16; } __attribute__((packed, aligned(2))) Rec08021530;

void func_0809B5A8(void *p, PairBB *q);
i32 func_0801FDAC(i32 arg0);
i32 func_0801FE58(void *object, i32 arg);
i32 func_08021054(void *object);
i32 func_0809ADAC(void *state);
i32 func_0809ADE8(void *state);
i32 func_0809B56C(void *state);
i32 func_080D0692(i32 a, i32 b);

void func_080212B0(u8 *obj, Rec08021530 *rec)
{
    PairBB val;

    if (func_0809B56C(*(void **)((u8 *)obj + 0x34)) != 1)
        return;
    if (rec->id != *(u16 *)((u8 *)obj + 4))
        return;
    {
        i32 q = func_0809ADAC(*(void **)((u8 *)obj + 0x34));
        i32 rad = func_0801FDAC(q);
        i32 ex = *(i16 *)((u8 *)obj + 0xA);
        i32 dx = rec->x - ex;
        i32 ey = *(i16 *)((u8 *)obj + 0xE);
        i32 dy = rec->y - ey;

        if (dx * dx + dy * dy > rad * rad)
            return;
        func_0801FE58(obj, 0xA9);
        if (*(i32 *)((u8 *)*(void **)((u8 *)obj + 0x34) + 0x20) == 5)
            func_08021054(obj);
        val.x = (i32)(u16)(func_080D0692(q * 960, 0xFB) + 0x1E0);
        func_0809B5A8(*(void **)((u8 *)obj + 0x34), &val);
        if (*(u8 *)((u8 *)obj + 0x40) == 0)
            func_08020F78(obj, func_08020FF8(obj), *(u8 *)((u8 *)obj + 0x20));
        func_0809ADE8(*(void **)((u8 *)obj + 0x34));
    }
}
