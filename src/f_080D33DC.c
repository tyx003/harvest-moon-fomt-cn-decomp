/* HMcn semantic names: generated ABI aliases */
#define DiaryMenu_SceneCtor func_08004B70
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void *func_080005D4(u32);
extern void *DiaryMenu_SceneCtor(void *);
extern void func_080D30CC(void *, i32, void *);

typedef struct TransferD3C70 { void **from; void *value; } TransferD3C70;

static inline void *takeD3C70(TransferD3C70 *t) {
    void *v = t->value;
    *t->from = NULL;
    return v;
}

void **func_080D33DC(void **dest) {
    void *tmp;
    void *v;
    TransferD3C70 t;
    void **vt;

    v = DiaryMenu_SceneCtor(func_080005D4(8));
    tmp = v;
    t.from = &tmp;
    t.value = v;
    *dest = takeD3C70(&t);
    if (tmp != NULL) {
        vt = *(void ***)tmp;
        func_080D30CC(tmp, 3, vt[2]);
    }
    return dest;
}
