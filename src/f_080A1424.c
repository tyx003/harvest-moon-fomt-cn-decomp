#include "prelude.h"
#undef EC

typedef struct {u16 a:10;u8 b:6;u16 c:10;u8 d:6;u16 e:10;u8 f:6;} __attribute__((packed,aligned(2))) InitA;
void *func_080D314C(void*,const void*,u32);
void *func_080A1424(u8 *p){
    InitA x;
    InitA *px;
    u32 va, vb, vc, ve, flag;
    px = &x;
    va = 23;
    px->a = va;
    vb = 0xC0;
    ((u8*)px)[1] = vb | (((u8*)px)[1] & 3);
    vc = 3;
    px->c = vc;
    flag = 0;
    ((u8*)px)[3] &= 3;
    ve = 4;
    px->e = ve;
    func_080D314C(p, &x, 6);
    p[6] = flag;
    return p;
}
