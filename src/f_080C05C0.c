/* HMcn semantic names: generated ABI aliases */
#define SceneContext_InputGetNewKeys func_080088D4
#include "prelude.h"
#undef EC

typedef struct {
    u8 pad0[0x5AC];
    i32 w5AC;
    u8 pad5B0[0x48];
    u8 f5F8;
    u8 f5F9;
    u8 f5FA;
    u8 f5FB;
    u8 f5FC;
    u8 pad5FD[0x0C];
    u8 f609;
    u8 pad60A[0x04];
    u8 f60E;
} Obj080C0BC4;

i32 SceneContext_InputGetNewKeys(void **object);
void func_080C033C(void *object);

void func_080C05C0(Obj080C0BC4 *o)
{
    u32 flag;
    i32 v;

    flag = SceneContext_InputGetNewKeys((void **)o);
    flag &= 1;
    if (flag == 0) {
        if (o->f609 != 0) {
            v = o->f5FC + 1;
            o->f5FC = v;
            if ((u8)v == 0x1E) {
                o->f609 = 0;
                o->f60E = 1;
                o->f5FC = 0;
            }
        }
        return;
    }

    if (o->f609 == 0) {
        o->f60E = 1;
    }
    o->f609 = 1;
    o->f5FC = 0;
    v = o->f5FA + 1;
    o->f5FA = v;
    if ((u8)v > 1) {
        if ((u8)v <= 0x14) {
            if (o->f5FB <= 0xC) {
                o->f5F8 = o->f5F8 + 1;
                o->f5F9 = 0;
                if (o->f5F8 > 4) {
                    o->f5F8 = 0;
                    if (o->w5AC <= 2) {
                        o->w5AC = o->w5AC + 1;
                        o->f60E = 1;
                    }
                }
            } else {
                o->f5F9 = o->f5F9 + 1;
                o->f5F8 = 0;
                if (o->f5F9 > 2) {
                    o->f5F9 = 0;
                    if (o->w5AC > 0) {
                        o->w5AC = o->w5AC - 1;
                        o->f60E = 1;
                    }
                }
            }
            o->f5FB = 0;
        }
    }
    func_080C033C(o);
}
