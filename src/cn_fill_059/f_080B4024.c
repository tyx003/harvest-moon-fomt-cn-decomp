#include "prelude.h"
#undef EC

i32 func_080088E4(void *);
i32 func_08008920(void *);
i32 func_08008928(void *);
i32 func_08008948(void *);
i32 func_08008954(void *);
void func_08050AC8(i32, i32, i32, i32, i32, i32, void *);

typedef struct {
    u8 pad0[0x708];
    u8 unk708;
    u8 pad1[0x718 - 0x709];
    i32 w718;
    u8 pad2[0xB14 - 0x71C];
    i32 wB14;
    i32 wB18;
    u8 pad3[0xB31 - 0xB1C];
    u8 bB31;
    u8 bB32;
    u8 pad4[0xB3D - 0xB33];
    u8 bB3D;
    u8 bB3E;
    u8 bB3F;
    u8 pad5[0xB58 - 0xB40];
    u8 bB58;
} Obj;

void func_080B4024(Obj *obj) {
    i32 a1, a2, a3, a4, a5, v;
    u8 *end;

    obj->bB31 = 0;
    obj->bB32 = 0;
    obj->wB18 = obj->bB58;
    obj->wB14 = 0;
    obj->bB3D = 0x16;
    obj->bB3E = 0x16;
    obj->bB3F = 0x16;
    v = obj->w718;
    a1 = func_080088E4(obj);
    a2 = func_08008928(obj);
    a3 = func_08008920(obj);
    a4 = func_08008948(obj);
    a5 = func_08008954(obj);
    end = &obj->unk708;
    func_08050AC8(v, a1, a2, a3, a4, a5, end);
}
