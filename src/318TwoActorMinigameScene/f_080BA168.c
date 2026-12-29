#include "prelude.h"
#undef EC

typedef struct {
    u8 pad0[0x84];
    i32 f84;
    u8 pad1[4];
    u16 w8C;
    u8 pad2[7];
    u8 b95;
    u8 pad3[0x2E];
    i32 fC4;
    u8 pad4[4];
    u16 wCC;
    u8 pad5[7];
    u8 bD5;
    u8 pad6[0xA3E];
    i32 fB14;
    u8 pad7[0x28];
    i32 fB40;
    i32 fB44;
    u8 pad8[8];
    i32 fB50;
} Obj;

void func_080BA168(Obj *obj) {
    if (obj->f84 < 0) {
        if ((obj->w8C >> 8) <= 0x47) {
            obj->b95 = 2;
        }
        obj->w8C += 0x300;
        obj->fB14 = 3;
        obj->fB40 = 0;
        obj->fB44 = 3;
        obj->fB50 = 1;
        return;
    }
    if (obj->fC4 < 0) {
        if ((obj->w8C >> 8) <= 0x47) {
            obj->bD5 = 2;
        }
        obj->wCC += 0x300;
        obj->fB14 = 3;
        obj->fB44 = 1;
        obj->fB40 = 3;
        obj->fB50 = 1;
    }
}
