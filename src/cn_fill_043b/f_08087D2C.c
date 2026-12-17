#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E50A4[], D_080E51D4[];
extern i32 func_08086580(i32);
extern i32 func_08085A64(i32);
void *func_080005D4(i32 size);

typedef void (*Cb)(void *, i32);
typedef struct { u32 vt; u32 prev; i32 x; i32 state; i8 id; } Obj20;
typedef struct { u32 vt; u32 prev; i32 x; i32 state; } Obj16;
typedef struct { void *a; void *b; void *c; void *d; } Tmp;

void *func_08087D2C(void **arg0, u8 *arg1) {
    Obj16 *o1;
    Obj20 *o2;
    void *tp;
    void *chk;
    void *p;
    struct { void * volatile old; Tmp t; } f;
    i32 id;
    i32 r;
    i32 x; i32 x1;
    i32 st;
    i32 vs;
    void *head;

    id = func_08086580(*(i32 *)(arg1 + 4));
    if (id != -1) {
        r = func_08085A64(*(i32 *)(arg1 + 4));
        vs = 1;
        if (r != 0)
            vs = 2;
        o1 = func_080005D4(0x10);
        head = *(void **)(arg1 + 8);
        *(void **)(arg1 + 8) = NULL;
        f.t.a = head;
        st = 1;
        if (r != 0)
            st = 2;
        tp = &f.t;
        x1 = *(i32 *)(arg1 + 0x10);
        o1->vt = (u32)D_080E51D4;
        f.t.a = NULL;
        o1->prev = (u32)head;
        o1->x = x1;
        o1->state = st;
        f.old = o1;
        o2 = func_080005D4(0x14);
        head = f.old;
        f.old = NULL;
        x = *(i32 *)(arg1 + 0x10);
        o2->vt = (u32)D_080E50A4;
        f.t.b = NULL;
        o2->prev = (u32)head;
        o2->x = x;
        o2->state = vs;
        o2->id = id;
        f.t.c = tp;
        f.t.d = o2;
        f.t.a = NULL;
        *arg0 = o2;
        chk = f.old;
        if (chk) {
            ((Cb)(*(u32 **)chk)[2])(chk, 3);
        }
    } else {
        p = *(void **)(arg1 + 8);
        *(void **)(arg1 + 8) = NULL;
        *arg0 = p;
    }
    return arg0;
}
