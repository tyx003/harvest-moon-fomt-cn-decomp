#include "prelude.h"
#undef EC

i32 func_080088CC(void);

typedef struct {
    u8 pad0[0x8BC];
    i32 state;
    u32 pad1;
    u8 flag;
} Obj080C7E28;

void func_080C781C(Obj080C7E28 *obj) {
    i32 b = func_080088CC();
    if (obj->state > 7) return;
    if (b & 0x20) {
        if (obj->state != 6)
            if (obj->state != 7)
                if (obj->state != 4) { obj->state = 4; goto flag; }
    }
    if (b & 0x10) {
        if (obj->state != 6)
            if (obj->state != 7)
                if (obj->state != 5) { obj->state = 5; goto flag; }
    }
    if (b & 0x40) {
        if (obj->state != 4)
            if (obj->state != 5)
                if (obj->state != 6) { obj->state = 6; goto flag; }
    }
    if (b & 0x80) {
        if (obj->state != 4)
            if (obj->state != 5)
                if (obj->state != 7) { obj->state = 7; goto flag; }
    }
    return;
flag:
    obj->flag = 1;
}
