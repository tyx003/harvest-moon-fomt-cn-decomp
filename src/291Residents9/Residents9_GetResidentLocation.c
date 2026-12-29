#include "prelude.h"
#undef EC

typedef struct {u16 a:10;u8 b:6;u16 c:10;u8 d:6;u16 e:10;u8 f:6;} __attribute__((packed,aligned(2))) InitA;
void *func_0809FA68(i32, i32);
void func_0809DD64(void *, void *);
void *func_080D314C(void*,const void*,u32);
static inline void initA(InitA*x,u32 a,u32 b,u32 c,u32 d,u32 e){x->a=a;{u16 bb;bb=b;x->b=bb;}x->c=c;x->d=d;x->e=e;}
void *func_0809FDF0(u8 *p, i32 a, i32 b) {
    InitA x;
    void *r = func_0809FA68(a, b);
    if (r) {
        func_0809DD64(p, r);
    } else {
        u32 z = 0;
        initA(&x, 2, z, z, z, z);
        func_080D314C(p, &x, 6);
        p[6] = z;
    }
    return p;
}
