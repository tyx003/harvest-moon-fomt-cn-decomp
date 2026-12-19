#include "prelude.h"
#include "gbaio.h"
#undef EC

void func_080D042C(void *);

typedef struct {
    i32 command;
    i32 pad4[3];
    void *ptr;
    i32 pad14;
    i32 mode;
    u16 half;
} Rec;

typedef struct {
    u8 pad[0x14];
    i32 f14;
    u8 pad2[0x18];
    void *f30;
} Obj;

void func_080CFE60(void) {
    Rec rec;

    (*(Obj **)(MEM_IWRAM + 0x420))->f14 = 5;
    if ((*(Obj **)(MEM_IWRAM + 0x420))->f30 != 0) {
        rec.command = 1;
        func_080D042C(&rec);
    }
    rec.command = 4;
    rec.ptr = (void *)((u8 *)(*(Obj **)(MEM_IWRAM + 0x420)) + 0x24);
    rec.mode = 2;
    rec.half = 0;
    func_080D042C(&rec);
    rec.command = 3;
    rec.ptr = (void *)((u8 *)(*(Obj **)(MEM_IWRAM + 0x420)) + 0x2C);
    rec.mode = 2;
    rec.half = 0;
    func_080D042C(&rec);
    rec.command = 2;
    rec.ptr = (void *)((u8 *)(*(Obj **)(MEM_IWRAM + 0x420)) + 0x28);
    rec.mode = 2;
    rec.half = 0;
    func_080D042C(&rec);
}
