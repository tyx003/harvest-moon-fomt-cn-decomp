#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 D_080E50A4[], D_080E51E4[];
extern i32 func_0807BA6C(i32);
void *func_080005D4(i32);
typedef void (*Cb)(void *, i32);
typedef struct { u32 vt; u32 prev; i32 x; i32 state; i8 id; } Obj20;
typedef struct { u32 vt; u32 prev; i32 x; i32 state; } Obj16;
typedef struct { void *a; void *b; void *c; void *d; } Tmp;
void *func_0807CC5C(void **arg0, u8 *arg1) {
    Obj16 *o1; Obj20 *o2; void *tp; void *chk; void *p; void *head2;
    struct { void * volatile old; Tmp t; } f;
    i32 id; i32 x; i32 x1; i32 st; void *head; i32 st2;
    id = func_0807BA6C(*(i32 *)(arg1 + 4));
    if (id != -1) {
        o1 = func_080005D4(0x10);
        head = *(void **)(arg1 + 8);
        *(void **)(arg1 + 8) = NULL;
        f.t.a = head;
        tp = &f.t;
        x1 = *(i32 *)(arg1 + 0x10);
        st = 1;
        o1->vt = (u32)D_080E51E4;
        f.t.a = NULL;
        o1->prev = (u32)head;
        o1->x = x1;
        o1->state = st;
        f.old = o1;
        o2 = func_080005D4(0x14);
        head2 = f.old; f.old = NULL;
        x = *(i32 *)(arg1 + 0x10); st2 = 3;
        o2->vt = (u32)D_080E50A4;
        f.t.b = NULL; o2->prev = (u32)head2; o2->x = x; o2->state = st2;
        o2->id = id; f.t.c = tp; f.t.d = o2; f.t.a = NULL;
        *arg0 = o2;
        chk = f.old;
        if (chk) ((Cb)(*(u32 **)chk)[2])(chk, 3);
    } else {
        p = *(void **)(arg1 + 8); *(void **)(arg1 + 8) = NULL; *arg0 = p;
    }
    return arg0;
}
