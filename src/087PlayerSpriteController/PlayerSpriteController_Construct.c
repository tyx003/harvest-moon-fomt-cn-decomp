#include "prelude.h"
#define PlayerSpriteController_Construct func_0802AFF4
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u32 w[9]; u32 vt; } Sub0802B;
typedef struct { u32 a[5]; } Rest0802B;
typedef struct { u8 tag; Sub0802B obj; Rest0802B rest; u8 b40, b41, b42, b43; u32 w; } Ent0802B;
typedef struct { u32 n; Ent0802B e[6]; u8 f280, f281; } Arr0802B;
typedef struct __attribute__((packed)) { u8 v; } Tiny0802B;
extern u8 D_080E6754[], D_080E6868[], D_080F1264[];
void func_080322F4(void *, void *, i32, void *, i32, i32, i32, i32, Tiny0802B);
i32 _call_via_r1(void **, i32);
void func_080A4438(void *, i32, i32, void *, i32, i32, Tiny0802B);
void func_080A41EC(void *, i32);
void sub_080DC88C(void *, void *);
static inline void Init0802B(void *owner, void *dst, i32 via, Tiny0802B zero) { func_080A4438(dst, via, 0, owner, 2, 1, zero); }
static inline void Ctor0802B(Ent0802B *e, i32 via, void *owner, Tiny0802B zero) {
    u16 *wp;
    e->tag = 0;
    func_080A4438(&e->obj, via, 0, owner, 0, 0x12, zero);
    wp = (u16 *)&e->w;
    wp[0] = 0;
    wp[1] = 0;
}
static inline void Add0802B(Arr0802B *a, Ent0802B *e) {
    Ent0802B *p;
    Sub0802B *o;
    if (a->n <= 5) {
        p = &a->e[a->n];
        if (p != 0) {
            p->tag = e->tag;
            o = &p->obj;
            sub_080DC88C(o, &e->obj);
            o->vt = (u32)D_080E6868;
            p->rest = e->rest;
            p->b40 = e->b40;
            p->b41 = e->b41;
            p->b42 = e->b42;
            p->b43 = e->b43;
            p->w = e->w;
        }
        a->n++;
    }
}
/* Start of the player sprite controller: constructs the base controller,
 * installs its own vtable at +4, and initializes the held sprite and six
 * footprint slots. The previous routines operate on the actor itself. */
void *PlayerSpriteController_Construct(u8 *arg0, void ***arg1)
{
    Ent0802B e;
    u32 i;
    Arr0802B *cp;
    Tiny0802B one, zero;
    one.v = 1;
    zero.v = 0;
    func_080322F4(arg0, arg1, 6, (u8*)0x080F0A78, 3, 1, 0, 1, one);
    *(u32 *)(arg0 + 4) = (u32)D_080E6754;
    Init0802B(*arg1, arg0 + 0x8C, _call_via_r1((void **)*arg1, (i32)(*(void ***)*arg1)[0x64 / 4]), zero);
    ((Arr0802B *)(arg0 + 0xCC))->n = 0;
    ((Arr0802B *)(arg0 + 0xCC))->f281 = 0;
    for (i = 0; i <= 5; i++) {
        zero.v = 0;
        Ctor0802B(&e, _call_via_r1((void **)*arg1, (i32)(*(void ***)*arg1)[0x68 / 4]), *arg1, zero);
        Add0802B((Arr0802B *)(arg0 + 0xCC), &e);
        func_080A41EC(&e.obj, 2);
    }
    ((Arr0802B *)(arg0 + 0xCC))->f280 = 0;
    return arg0;
}
