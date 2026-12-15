#include "prelude.h"
#undef EC

typedef struct {
    i32 w0, w4, w8, wC;
    u8 f10, f11, f12, f13;
    u8 pad2[0xC];
    i16 m20, m22, m24, m26;
    i32 lim;
} ObjA;

typedef struct { i16 x0, x2, x4, x6; } ObjB;

void func_080AB294(void *);
void func_080AB308(void *);
void func_080AB380(void *);
void func_080AB3FC(void *);

void func_080AB4C8(ObjA *o, ObjB *a, i32 flag)
{
    i32 v;
    i32 w;

    if (o->m20 < a->x4 && a->x0 < o->m24) {
        v = o->m26 - a->x2;
        if (v <= 0) {
            if (o->w0 > o->lim) {
                func_080AB294(o);
                w = o->w0;
            } else {
                w = o->w0;
            }
            if (v + w > 0) {
                o->w0 = -v;
                if (flag == 1) {
                    o->f10 = 0;
                }
            }
        }
        v = o->m22 - a->x6;
        if (v >= 0) {
            i32 t = o->w4;
            if (t < -o->lim) {
                func_080AB308(o);
                w = o->w4;
            } else {
                w = t;
            }
            if (v + w < 0) {
                o->w4 = -v;
                if (flag == 1) {
                    o->f11 = 0;
                }
            }
        }
    }
    if (o->m22 < a->x6 && a->x2 < o->m26) {
        v = o->m20 - a->x4;
        if (v >= 0) {
            i32 t2 = o->w8;
            if (t2 < -o->lim) {
                func_080AB380(o);
                w = o->w8;
            } else {
                w = t2;
            }
            if (v + w < 0) {
                o->w8 = -v;
                if (flag == 1) {
                    o->f12 = 0;
                }
            }
        }
        v = o->m24 - a->x0;
        if (v <= 0) {
            if (o->wC > o->lim) {
                func_080AB3FC(o);
                w = o->wC;
            } else {
                w = o->wC;
            }
            if (v + w > 0) {
                o->wC = -v;
                if (flag == 1) {
                    o->f13 = 0;
                }
            }
        }
    }
}
