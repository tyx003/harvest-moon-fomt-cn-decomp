#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void *func_08008920(void *);
extern int *func_08008948(void *);
extern void func_08009308(void *, void *);
extern void func_08009354(void *, int, int, int);
extern void func_08078150(void *);
extern void func_080087D0(void *);
extern void func_080094C0(void *, int);
extern int D_080E4FC0[];

struct Obj { int a; int b; void *vptr; void *m; };

static inline void Obj_ctor(struct Obj *this, void *p) {
    this->a = 0;
    this->b = 0;
    this->vptr = D_080E4FC0;
    func_08009308(&this->m, p);
}

void func_08077868(void *obj) {
    u16 v;
    u16 *pv = &v;
    struct Obj o;
    int *q;
    char *w;
    int x;
    w = func_08008920(obj);
    v = 0x3F;
    *(u16 *)(w + 0x50) = 0x3F;
    Obj_ctor(&o, func_08008920(obj));
    { int id = 0x889; func_08009354(&o.m, id, 1, 1); }
    q = func_08008948(obj);
    ((void (*)(int *, void *))(*(int *)(q[2] + 0x10)))(q, &o);
    while ((x = o.a, (-x | x) < 0)) {
        func_08078150(obj);
        func_080087D0(obj);
    }
    func_080094C0(&o, 2);
}
