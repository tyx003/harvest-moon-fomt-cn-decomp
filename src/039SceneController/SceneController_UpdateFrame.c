/* HMcn semantic names: generated ABI aliases */
#define SceneController_UpdateFrame func_08011CB8
#include "prelude.h"

typedef struct { void *prev; void *next; const void *vt; } Base;
typedef struct { Base b; void *owner; } Item;
typedef struct { Base b; void *head; Base n; } Cont;
struct Obj;
typedef void (*Fn)(struct Obj *, void *);
typedef struct { i32 pad[4]; Fn f10; Fn f14; } VT;
typedef struct Obj { i32 a, b; VT *vt; } Obj;
extern Obj *D_08008AE8(u8 *);
extern void WaitForVBlank(u8 *);
extern void D_080098B4(void *, i32);
extern void D_080098E4(void *, i32);
extern void D_08009948(void *, void *);
extern u8 D_080E5B1C[], D_080E5B2C[], D_080E5B3C[], D_080E5C00[], D_080E5C24[], D_080E5C34[];

static inline void BaseCtor(Base *x) {
    x->vt = D_080E5C34;
    x->prev = 0;
    x->next = 0;
}
static inline void ItemA(Item *x, void *owner) { BaseCtor(&x->b); x->b.vt = D_080E5B3C; x->owner = owner; }
static inline void ItemB(Item *x, void *owner) { BaseCtor(&x->b); x->b.vt = D_080E5B2C; x->owner = owner; }
static inline void ItemC(Item *x, void *owner) { BaseCtor(&x->b); x->b.vt = D_080E5B1C; x->owner = owner; }
static inline void NodeD(Base *x) { BaseCtor(x); x->vt = D_080E5C24; }
static inline void ContCtor(Cont *x) {
    BaseCtor(&x->b);
    x->b.vt = D_080E5C00;
    x->head = &x->n;
    NodeD(&x->n);
    x->n.prev = &x->head;
    x->n.next = &x->n;
}

void SceneController_UpdateFrame(u8 *arg0, void *arg1) {
    Item i0;
    Item i1;
    Item i2;
    Cont c;
    u8 *r5;

    r5 = arg0;
    ItemA(&i0, r5 + 0x10);
    ItemB(&i1, arg1);
    ItemC(&i2, r5);
    ContCtor(&c);
    D_08009948(&c, r5 + 0x6C);
    D_08009948(&c, &i0);
    D_08009948(&c, &i2);
    D_08009948(&c, &i1);
    r5 += 0x68;
    { Obj *o = D_08008AE8(r5); o->vt->f10(o, &c); }
    WaitForVBlank(r5);
    { Obj *o = D_08008AE8(r5); o->vt->f14(o, &c); }
    D_080098E4(&c, 2);
    D_080098B4(&i2, 2);
    D_080098B4(&i1, 2);
    D_080098B4(&i0, 2);
}
