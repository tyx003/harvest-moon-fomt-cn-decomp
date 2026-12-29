#include "prelude.h"
#undef EC

i32 func_0800F07C(void *p);
u8 func_0800F0FC(void *p);
void func_0800F084(void *dst, void *src);
i32 func_0800F0C8(void *p);
i8 *func_0800DC98(void *p);
i8 *func_0800DDB4(void *p);
i8 *func_0800DF38(i8 *p);
i8 *func_0800DFB4(i8 *p);
u32 func_080D3330(i8 *s);
void func_080D314C(void *dst, void *src, u32 n);
extern i8 *D_08118C94;

typedef struct {
    i32 val;
    i32 temp;
    i8 c1;
    i8 c2;
} FALocal;

static inline i8 *CopyName(i8 *dst, i8 *src)
{
    u32 n;
    u32 len;
    u32 lim;
    i8 *p;
    i8 *q;
    n = func_080D3330(src);
    if (n > 99)
        n = 99;
    func_080D314C(dst, src, n);
    dst[n] = 0;
    p = D_08118C94;
    len = func_080D3330(dst);
    q = dst + len;
    lim = 99 - len;
    if (lim != 0) {
        n = func_080D3330(p);
        if (n > lim)
            n = lim;
        func_080D314C(q, p, n);
        q[n] = 0;
    }
    return dst;
}

i8 *func_080CF2BC(i32 unused, i8 *dst, i32 val)
{
    FALocal v;
    i8 *result;
    i8 *pb;
    i32 b;

    v.val = val;
    result = 0;
    *dst = 0;
    switch (func_0800F07C(&v.val)) {
    case 0:
        if (func_0800F0FC(&v.val)) {
            func_0800F084(&v.temp, &v.val);
            result = CopyName(dst, func_0800DC98(&v.temp));
        } else {
            func_0800F084(&v.temp, &v.val);
            result = func_0800DDB4(&v.temp);
        }
        break;
    case 1:
        if (func_0800F0FC(&v.val)) {
            b = func_0800F0C8(&v.val);
            pb = &v.c1;
            *pb = b;
            result = CopyName(dst, func_0800DF38(pb));
        } else {
            b = func_0800F0C8(&v.val);
            pb = &v.c2;
            *pb = b;
            result = func_0800DFB4(pb);
        }
        break;
    }
    return result;
}
