#include "prelude.h"
#include "gbaio.h"
#undef EC

void func_080D042C(void *);

typedef struct {
    u8 pad[0x14];
    i32 f14;
    u8 pad2[4];
    i32 f1C;
    i32 f20;
    u8 pad3[0x160];
    i32 f184;
} Obj;

typedef struct {
    i32 command;
    i32 pad4[3];
    void *ptr;
    i32 pad14;
    i32 mode;
    u16 half;
} Rec;

void func_080CFD78(void *arg0, u32 arg1) {
    Rec rec;
    u32 n;

    (*(Obj **)(MEM_IWRAM + 0x420))->f14 = 3;
    rec.command = 4;
    rec.ptr = (void *)((u8 *)(*(Obj **)(MEM_IWRAM + 0x420)) + 0x24);
    rec.mode = 2;
    rec.half = 0;
    func_080D042C(&rec);
    rec.command = 3;
    rec.ptr = arg0;
    n = (arg1 + 1) / 2;
    rec.mode = n;
    rec.half = 0;
    func_080D042C(&rec);
    (*(Obj **)(MEM_IWRAM + 0x420))->f1C = 0;
    (*(Obj **)(MEM_IWRAM + 0x420))->f20 = n;
    (*(Obj **)(MEM_IWRAM + 0x420))->f184 = 0;
}
