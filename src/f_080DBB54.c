#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 f0, f4, f8; void **slot; void **slotPtr; void *owned; } Cont;
extern void func_08093524(void *, void **, void *);
extern void func_080935A0(void **, void *);
extern void *func_08093594(void *);
extern void func_08093554(void *, i32);
void **func_080DBB54(void **out, u8 *self) {
    Cont c;
    void **ps = (void *)&c.slot;
    c.slot = NULL;
    func_08093524(&c, ps, *(void **)(self + 8));
    func_080935A0(ps, &c);
    if (c.slot != NULL) {
        void (**vt)(void *, i32) = *(void (***)(void *, i32))c.slot;
        vt[2](c.slot, 3);
    }
    {
        u8 *owner = *(u8 **)(self + 4);
        *(i32 *)(owner + 0xC) = (i32)func_08093594(&c);
    }
    {
        void *old = *(void **)(self + 4);
        *(void **)(self + 4) = NULL;
        c.slotPtr = ps;
        c.owned = old;
        c.slot = NULL;
        *out = old;
    }
    func_08093554(&c, 2);
    return out;
}
