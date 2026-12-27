/* HMcn semantic names: generated ABI aliases */
#define FieldObjectPresentation_RefreshFieldObjectPresentation func_0801F178
#include "prelude.h"

typedef struct { u32 w[8]; } Blob1F3F8;
typedef struct { u32 f0, f4, f8; u16 fC, fE; u32 f10; } DrawCtx1F3F8;

void *__builtin_new(i32);
u32 D_0800BF84(i32 *);
void __7ArticleUi(u8 *, i32);
u16 D_0800DF64(u8 *);
void *D_0805E568(u8 *, u8 *, i32, i32);
void *sub_080A4770(u8 *, void **, i32, i32);
void func_080D314C(void *, void *, i32);
i32 _call_via_r1(void *, i32);
void _call_via_r2(void *, i32, void *);
void _call_via_r3(void *, void *, u32, i32);
extern u8 D_080E6078[];

static inline void UpdateOldRegion(u8 *old, DrawCtx1F3F8 *draw, Blob1F3F8 *buf, u8 *qu, u16 t) {u32 *vt2;
            D_0805E568((u8 *)draw, qu, t, 0x100);
            vt2 = *(u32 **)draw->f0;
            _call_via_r3(buf, (void *)draw->f0, *(u16 *)((u8 *)draw->f4 + draw->fC * 4), vt2[4]);
            func_080D314C(buf, buf, 0x20);
            *(Blob1F3F8 *)((u8 *)old + 0x28) = *buf;
            *((u8 *)old + 0x48) = 1;
}
static inline Blob1F3F8 *const AsBlob(u8 *p){ return (Blob1F3F8 *)p; }
static inline void Prep(DrawCtx1F3F8 *d, u8 *qu, u16 t){ D_0805E568((u8 *)d, qu, t, 0x100); }
void FieldObjectPresentation_RefreshFieldObjectPresentation(u8 *obj) {
    Blob1F3F8 buf;
    DrawCtx1F3F8 s;
    u8 rec[4];
    u8 out[4]; u8 pad[4];
    
    void **slot;
    void **p;
    void *old;
    void *newObj;
    u8 *qu;
    u8 *qc;
    u32 *vt;
    u32 *vt2;
    u16 t;
    u8 *dst;
    i32 v;
    void *cur;

    if (_call_via_r1(obj, *(i32 *)(*(u32 *)obj + 0x14)) == 0x1D) {
        v = D_0800BF84((i32 *)(*(u8 **)(obj + 0x1038) + 0x1F4));
        if (v == 0x5F)
            return;
        __7ArticleUi((u8 *)rec, v);
        t = D_0800DF64((u8 *)rec);
        slot = (void **)(obj + 0x1068);
        old = *slot;
        if (old) {
            qu = (u8 *)_call_via_r1(obj, *(i32 *)(*(u32 *)obj + 0x64));
            { DrawCtx1F3F8 *d0 = &s; Prep(d0, qu, t); d0 = 0; }
            { DrawCtx1F3F8 *d = &s; void **m = (void **)s.f0; u32 *vv = *(u32 **)m; buf = ((Blob1F3F8 (*)(void *, u32))vv[4])(m, *(u16 *)((u8 *)((DrawCtx1F3F8 *)((u8 *)&buf + 32))->f4 + (d->fC << 2))); }
            func_080D314C(&buf, &buf, 0x20);
            *(Blob1F3F8 *)((u8 *)old + 0x28) = buf;
            *((u8 *)old + 0x48) = 1;
            return;
        }
        do{newObj = __builtin_new(0x4C);}while(0);
        qc = (u8 *)_call_via_r1(obj, *(i32 *)(*(u32 *)obj + 0x64));
        sub_080A4770(newObj, (void **)obj, 2, 0x1B);
        *(void **)((u8 *)newObj + 0x24) = D_080E6078;
        dst = (u8 *)newObj + 0x28;
        obj = *(u8 **)qc;
        do{do{do{do{do{do{do{do{_call_via_r3(out, qc, t, ((u32*)obj)[3]);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
        *AsBlob(dst) = ((Blob1F3F8 (*)(void *, u32))((u32*)obj)[4])(qc, **(u16 **)out);
        *((u8 *)newObj + 0x48) = 1;
        p = slot;
    } else {
        p = (void **)(obj + 0x1068);
        newObj = NULL;
    }
    cur = *p;
    if (newObj != cur && cur != NULL)
        _call_via_r2(cur, 3, *(void **)(*(u32 *)((u8 *)cur + 0x24) + 8));
    *p = newObj;
    
}
