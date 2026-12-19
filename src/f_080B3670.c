#include "prelude.h"
#undef EC

extern void func_080ADF1C(void *, void *);
extern void func_080D30CC(void *, i32, void *);

typedef struct Transfer3760 { void **from; void *value; } Transfer3760;

static inline void *take3760(Transfer3760 *t) {
    void *v = t->value;
    *t->from = NULL;
    return v;
}

void **func_080B3670(void **dest, void **src) {
    void *tmp;
    void *v;
    Transfer3760 t;
    void **vt;

    func_080ADF1C(&tmp, src[1]);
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
