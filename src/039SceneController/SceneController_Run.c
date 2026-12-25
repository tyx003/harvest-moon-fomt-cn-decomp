/* HMcn semantic names: generated ABI aliases */
#define SceneController_Run func_08011EF8
#include "prelude.h"

/* identical to sub_08003760 (matched), with its names changed by decomp.wtf */
extern void _call_via_r2(void *, i32, void *);
extern void sub_080D3960(void *, void *);

typedef struct Transfer3760 { void **from; void *value; } Transfer3760;

static inline void *take3760(Transfer3760 *t) {
    void *v = t->value;
    *t->from = NULL;
    return v;
}

void **SceneController_Run(void **dest, void **src) {
    void *tmp;
    void *v;
    Transfer3760 t;
    void **vt;

    sub_080D3960(&tmp, src[1]);
    v = tmp;
    t.from = &tmp;
    t.value = v;
    *dest = take3760(&t);
    if (tmp != NULL) {
        vt = *(void ***)tmp;
        _call_via_r2(tmp, 3, vt[2]);
    }
    return dest;
}
