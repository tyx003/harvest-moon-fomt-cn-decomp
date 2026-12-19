#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_08082864(void *);
extern void **func_080005D4(i32);
extern void func_080D30CC(void *, i32, void *);
typedef struct Transfer { void **from; void *value; } Transfer;
typedef struct Local { void *tmp; void * volatile scratch; } Local;
static inline void *take(Transfer *t) { void *v = t->value; *t->from = NULL; return v; }
void **func_080836A4(void **arg0, u8 *arg1) {
    Local loc;
    i32 kind;
    kind = func_08082864(*(void **)(arg1 + 4));
    if (kind == 0) {
        void *old = *(void **)(arg1 + 8);
        *(void **)(arg1 + 8) = NULL;
        *arg0 = old;
    } else if (kind == 1) {
        Transfer t;
        u8 *q = (u8 *)func_080005D4(0x10);
        void *old = *(void **)(arg1 + 8);
        void *next;
        *(void **)(arg1 + 8) = NULL;
        next = *(void **)(arg1 + 0x1C);
        *(void **)q = (void *)0x080E7124;
        loc.scratch = NULL;
        *(void **)(q + 4) = old;
        *(void **)(q + 8) = next;
        q[0xC] = 0;
        loc.tmp = q;
        t.from = &loc.tmp; t.value = loc.tmp;
        *arg0 = take(&t);
        if (loc.tmp != NULL) func_080D30CC(loc.tmp, 3, (*(void ***)loc.tmp)[2]);
    } else {
        u8 flag;
        Transfer t;
        u8 *q = (u8 *)func_080005D4(0x10);
        void *old = *(void **)(arg1 + 8);
        void *next;
        *(void **)(arg1 + 8) = NULL;
        next = *(void **)(arg1 + 0x1C);
        flag = 1;
        *(void **)q = (void *)0x080E7124;
        loc.scratch = NULL;
        *(void **)(q + 4) = old;
        *(void **)(q + 8) = next;
        q[0xC] = flag;
        loc.tmp = q;
        t.from = &loc.tmp; t.value = loc.tmp;
        *arg0 = take(&t);
        if (loc.tmp != NULL) func_080D30CC(loc.tmp, 3, (*(void ***)loc.tmp)[2]);
    }
    return arg0;
}
