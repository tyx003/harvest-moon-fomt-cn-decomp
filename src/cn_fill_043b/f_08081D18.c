#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_0807F174 (matched), with its names changed by decomp.wtf */
extern void func_080816A4(void *, void *);
i32 func_08000608();

typedef struct TransferF620 { void **from; void *value; } TransferF620;

static inline void *takeF620(TransferF620 *t) {
    void *v = t->value;
    *t->from = NULL;
    return v;
}

void **func_08081D18(void **dest, void **src) {
    void *tmp;
    void *v;
    TransferF620 t;

    func_080816A4(&tmp, src[1]);
    v = tmp;
    t.from = &tmp;
    t.value = v;
    *dest = takeF620(&t);
    func_08000608(tmp);
    return dest;
}
