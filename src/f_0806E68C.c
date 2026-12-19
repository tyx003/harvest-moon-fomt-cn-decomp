#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080034D8 (matched), with its names changed by decomp.wtf */
extern void func_0806D934(void *, void *);
extern void func_080D30CC(void *, i32, void *);

typedef struct Transfer3760 { void **from; void *value; } Transfer3760;

static inline void *take3760(Transfer3760 *t) {
    void *v = t->value;
    *t->from = NULL;
    return v;
}

void **func_0806E68C(void **dest, void **src) {
    void *tmp;
    void *v;
    Transfer3760 t;
    void **vt;

    func_0806D934(&tmp, src[1]);
    v = tmp;
    t.from = &tmp;
    t.value = v;
    *dest = take3760(&t);
    if (tmp != NULL) {
        vt = *(void ***)tmp;
        func_080D30CC(tmp, 3, vt[2]);
    }
    return dest;
}
