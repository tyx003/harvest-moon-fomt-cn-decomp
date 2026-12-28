/* HMcn semantic names: generated ABI aliases */
#define NpcWorldScriptCommands_ops100_CreateFarmHorse func_08014B08
#include "prelude.h"

typedef struct {
    u32 a:10;
    u32 b:6;
    u32 c:10;
    u32 d:6;
    u32 e:10;
} Packed6;

typedef struct { u32 a, b; } Pair9;
typedef struct { u8 pad[28]; u8 a; u8 b:1, c:1, rest:6; u32 d; Pair9 pair; } Rec9;

i32 sub_08009BF8(void *, Rec9 *);
i32 sub_0809BC20(void *, void *, i32);
i32 func_080D314C(void *, void *, i32);

void NpcWorldScriptCommands_ops100_CreateFarmHorse(u8 *object, i32 arg1, i32 arg2, i32 arg3, i32 arg4, i32 arg5) {
    Rec9 sp0;
    u8 sp2C[8];
    Packed6 sp34;
    i32 sp3C;
    u8 *sp40;
    Packed6 *rec;
    u32 t1, t2;
    u8 *o;
    u8 *r;

    sp3C = arg2;
    sp40 = *(u8 **)(object + 4);
    if (arg1 == 0) {
        o = *(u8 **)(sp40 + 0x8C) + 0x14;
        rec = &sp34;
        rec->a = arg3;
        t1 = (u16)arg4;
        rec->b = t1 & 0x3F;
        rec->c = t1 >> 6;
        t2 = (u16)arg5;
        rec->d = t2 & 0x3F;
        rec->e = t2 >> 6;
        func_080D314C(sp2C, rec, 6);
        sp2C[6] = arg1;
        sub_0809BC20(&sp0, sp2C, sp3C * 0x78);
        sub_08009BF8(o, &sp0);
        (*(void (**)(u8 *, i32))(**(u8 ***)(sp40 + 0xA8) + 0x38))(*(u8 **)(sp40 + 0xA8), 0x2C);
        r = (*(u8 *(**)(u8 *, i32))(**(u8 ***)(sp40 + 0xA8) + 0x40))(*(u8 **)(sp40 + 0xA8), 0x2C);
        if (r != NULL) {
            if ((u8)(*(i32 (**)(u8 *))(*(u8 **)(r + 0x14) + 0x28))(r) == 0) {
                (*(void (**)(u8 *))(*(u8 **)(r + 0x14) + 0x20))(r);
            }
        }
    }
}
