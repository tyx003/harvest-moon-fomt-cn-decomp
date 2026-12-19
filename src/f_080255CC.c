#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0800EB1C(void *);
i32 func_0800EBA4(void *);
void func_0802A31C(void *);
i32 func_08008CD8(void **);
void func_08008B74(void *, i32);
typedef struct { void **begin, **end; } Vec;
Vec *func_080D30C8(void *, void *);
typedef struct { void *obj; u8 pad[0x34]; void *f38; u8 f3C; } Self2584C;

void func_080255CC(Self2584C *self, u8 mode) {
    i32 ok;
    void *p, *chosen;
    Vec *v;
    void **it, **end;

    if (mode == 0)
        ok = func_0800EB1C(self->f38);
    else
        ok = func_0800EBA4(self->f38);
    if (ok == 0)
        return;
    func_0802A31C(self);
    self->f3C = 0x14;
    p = self->obj;
    v = func_080D30C8(p, *(void **)((u8 *)*(void **)p + 0x14C));
    it = v->begin;
    end = v->end;
    while (it != end) {
        if ((u8)func_08008CD8(*it)) {
            it++;
        } else {
            chosen = *it;
            goto found;
        }
    }
    chosen = end[-1];
found:
    func_08008B74(chosen, 0x6B);
}
