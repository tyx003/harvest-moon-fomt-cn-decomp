/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_Unresolved_08008AE8 func_08008AE8
#define IntrusiveTaskList_NodeDestroy func_080098B4
#define IntrusiveTaskList_Destroy func_080098E4
#define IntrusiveTaskList_Append func_08009948
#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { void *prev; void *next; const void *vt; } Base;
typedef struct { Base b; void *owner; } Item;
typedef struct { Base b; void *head; Base n; } Cont;
struct Obj;
typedef void (*Fn)(struct Obj *, void *);
typedef struct { i32 pad[4]; Fn f10; Fn f14; } VT;
typedef struct Obj { i32 a, b; VT *vt; } Obj;
extern Obj *SceneContext_Unresolved_08008AE8(u8 *);
extern void WaitForVBlank(u8 *);
extern void IntrusiveTaskList_NodeDestroy(void *, i32);
extern void IntrusiveTaskList_Destroy(void *, i32);
extern void IntrusiveTaskList_Append(void *, void *);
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

void SceneContext_UpdateFrame(u8 **arg0) {
    Item i0;
    Item i1;
    Item i2;
    Cont c;
    u8 *r5;

    r5 = *arg0;
    ItemA(&i0, r5 + 0x34);
    ItemB(&i1, r5 + 0x8C);
    ItemC(&i2, r5 + 0x24);
    ContCtor(&c);
    IntrusiveTaskList_Append(&c, r5 + 0x494);
    IntrusiveTaskList_Append(&c, &i0);
    IntrusiveTaskList_Append(&c, &i2);
    IntrusiveTaskList_Append(&c, &i1);
    r5 += 0x490;
    { Obj *o = SceneContext_Unresolved_08008AE8(r5); o->vt->f10(o, &c); }
    WaitForVBlank(r5);
    { Obj *o = SceneContext_Unresolved_08008AE8(r5); o->vt->f14(o, &c); }
    IntrusiveTaskList_Destroy(&c, 2);
    IntrusiveTaskList_NodeDestroy(&i2, 2);
    IntrusiveTaskList_NodeDestroy(&i1, 2);
    IntrusiveTaskList_NodeDestroy(&i0, 2);
}
