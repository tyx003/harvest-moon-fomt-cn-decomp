/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define DmaTransfer_BuildFillDescriptor func_08008F68
#define InputManager_ConstructDefault func_080091F0
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StateDestroy func_0800932C
#define ScreenFade_StartTowardFull func_08009380
#define ScreenFade_Update func_080093B4
#define ScreenFade_GetStep func_080094AC
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u16 D_080F120A[];
extern void *D_080F8230[];
void SceneContext_SetDisplayFlagAndWait(void*); void SceneContext_UpdateFrame(void*); void SceneContext_InputUpdateKeys(void*);
void *SceneContext_GetInput(void*); void *SceneContext_GetTransferQueue(void*); u16 *SceneContext_GetDisplayRegs(void*); void *SceneContext_GetResourceQueue(void*); void *SceneContext_GetTaskQueue(void*); void *SceneContext_GetEvents(void*);
void *func_080005D4(u32); void *ScreenFade_StateConstruct(void*,void*); void ScreenFade_StateDestroy(void*,i32); i16 ScreenFade_GetStep(void*); void ScreenFade_StartTowardFull(void*,i32,i32,i32); void ScreenFade_Update(void*);
void func_0803EB60(void*,void*); void func_080AD15C(void*);
void func_08050A98(void*,i32); i32 func_08050AC0(void*); void *func_08050B7C(void*);
i32 func_08050AC8(void*,void*,void*,void*,void*,void*,void*);
u8 func_08032104(void*); void func_080E0184(void*,void*);
void InputManager_ConstructDefault(void*,u32); void DmaTransfer_BuildFillDescriptor(void*,u16,i32,i32);
void *func_080CFA7C(u32); void *func_080D3378(u32); void func_080CFAE4(void*); void *func_080D31B0(void*,const void*,u32);

typedef struct { void **begin, **end; i32 pad; void **cap; } PVec;
typedef struct { u32 w[4]; } Rec16;
typedef struct { Rec16 *begin, *end; i32 pad; Rec16 *cap; } RVec;
typedef struct { void *owner; void *p; } Ref;

#define W(p, o) (*(i32 *)((u8 *)(p) + (o)))
#define P(p, o) (*(void **)((u8 *)(p) + (o)))
#define H(p, o) (*(u16 *)((u8 *)(p) + (o)))
#define B(p, o) (*(u8 *)((u8 *)(p) + (o)))
#define VC0(o, off, T) (*(T *)(*(u8 **)(o) + (off)))
typedef void (*FnD)(void *, i32);
typedef i32 (*FnI)(void *);
typedef u8 (*FnB)(void *);
typedef void *(*FnG)(void *, i32);
typedef void (*FnP)(void *, void *);

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline void **AllocP(u32 n) { return n != 0 ? (void **)Allocate(n * 4) : 0; }
static inline void **CopyP(void **first, void **last, void **result) {
    void **r; if (last != first) { u32 n = (u8 *)last - (u8 *)first; r = (void **)((u8 *)func_080D31B0(result, first, n) + n); } else r = result;
    return r;
}
static inline void FillInsertP(PVec *v, void **pos, u32 n, void *const *x) {
    u32 old_size = pos - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    void **new_start = AllocP(len);
    void **new_finish;
    new_finish = CopyP(v->begin, pos, new_start);
    { u32 k = n; for (; k != 0; k--) { *new_finish++ = *x; } if (v->begin != 0) { func_080CFAE4(v->begin); } }
    { void **ec = (void **)(len * 4 + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; }
}
static inline void PushBackP(PVec *v, void *const *x) {
    if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsertP(v, v->end, 1, x); }
}

static inline Rec16 *AllocR(u32 n) { return n != 0 ? (Rec16 *)Allocate(n * 16) : 0; }
static inline Rec16 *UCopyR(Rec16 *first, Rec16 *last, Rec16 *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline Rec16 *UFillNR(u32 n, Rec16 *first, const Rec16 *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void DestroyR(Rec16 *first, Rec16 *last) { for (; first != last; first++) { } }
static inline void DeallocR(Rec16 *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsertR(RVec *v, Rec16 *pos, u32 n, const Rec16 *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Rec16 *new_start = AllocR(len);
    Rec16 *new_finish;
    new_finish = new_start;
    new_finish = UCopyR(v->begin, pos, new_finish);
    if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillNR(n, new_finish, x); }
    { Rec16 *l = v->end; DestroyR(v->begin, l); }
    DeallocR(v->begin);
    { Rec16 *ec = (Rec16 *)(len * sizeof(Rec16) + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; }
}
static inline void *Id(void *p) { return p; }
static inline void PushRecR(RVec *v0, u32 *t, u16 h, i32 k) {
    RVec *v = v0; const Rec16 *x;
    DmaTransfer_BuildFillDescriptor(t, h, k, 2);
    x = (const Rec16 *)Id(t);
    if (v0->end != v0->cap) { if (v0->end != 0) { *v0->end = *x; } v0->end++; } else { FillInsertR(v, v0->end, 1, x); }
}
static inline void MkRefI(Ref *t0, void *o, void *v) { Ref *u = t0; u->owner = o; t0->p = v; u = 0; }
static inline void ResetA(void **slot, void *t) { void *p = t; void *old = *slot; if (p != old && old != 0) { ScreenFade_StateDestroy(old, 3); } *slot = p; }
static inline void ResetV0d(void **dst, void **slot, void *t) { void *p = t; void *old = *slot; if (p != old && old != 0) { VC0(old, 8, FnD)(old, 3); } *dst = p; }
static inline void ResetD(void **slot, void *t) { void *p = t; void *old = *slot; if (p != old && old != 0) { func_08050A98(old, 3); } *slot = p; }
static inline void DelV0(void *p) { if (p != 0) { VC0(p, 8, FnD)(p, 3); } }
static inline void SetP(void **d, void *v) { *d = v; }
static inline void DlgUpdate(void *m, void *k, void *bf, void *a, void *b, void *v, void *c) { func_08050AC8(m, k, bf, a, b, v, c); }
static inline u32 Fading(void *f) { return ScreenFade_GetStep(f) != 0; }

#define STATE W(p, 0x364)
#define OBJ P(p, 0x368)
#define DLG P(p, 0x36C)
#define FADER P(p, 0x370)

#define io ((void *)(p + 4))
void **func_080DF848(void **out, u8 *p)
{
    union { u16 h; Rec16 r; struct { u32 pad; void *t; } o; struct { u32 pad[2]; u16 rec[18]; } in; } s;
    u32 blocked;

    SceneContext_SetDisplayFlagAndWait(io);
    { u16 *q = SceneContext_GetDisplayRegs(io); *(volatile u16 *)&s.h = 0x1040; *q = 0x1040; }
    { u16 *q = SceneContext_GetDisplayRegs(io); *(volatile u16 *)&s.h = 63; q[40] = 63; }
    { PVec *v = (PVec *)(p + 0x388); void *e = p + 0x378; PushBackP(v, &e); }
    { PVec *v = (PVec *)(p + 0x388); void *e = p + 0x37C; PushBackP(v, &e); }
    { PVec *v = (PVec *)(p + 0x388); void *e = p + 0x380; PushBackP(v, &e); }
    { PVec *v = (PVec *)(p + 0x388); void *e = p + 0x384; PushBackP(v, &e); }
    func_0803EB60(p + 12, D_080F8230[D_080F120A[W(p, 0x360)]]);
    STATE = 0;
    {
        Ref ref; void *q; void **dst = &OBJ; void **t;
        t = &s.o.t;
        func_080AD15C(t);
        do { q = *t; } while (0); { void **w = (void **)((u8 *)t + (((u32)(u16)(u32)t) >> 16)); MkRefI(&ref, w, q); *w = 0; }
        ResetV0d(dst, &OBJ, q);
        DelV0(s.o.t);
    }
    { void *a = ScreenFade_StateConstruct(func_080005D4(4), SceneContext_GetDisplayRegs(io)); ResetA(&FADER, a); }
    for (;;) {
        SceneContext_InputUpdateKeys(io);
        if ((({ u32 kk = H(SceneContext_GetInput(io), 8); kk & 8; })) && !Fading(FADER)) {
            if (!DLG || (func_08050AC0(DLG) != 1 && func_08050AC0(DLG) != 2)) {
                ScreenFade_StartTowardFull(FADER, 0x889, 1, 1); STATE = 1;
            }
        }
        if (DLG) {
            u32 flags; void *d; void *a, *b, *c, *e;
            { u32 f = H(SceneContext_GetInput(io), 8); u32 m = ~8; u32 lo = (u8)(f & m); flags = f & ~0xff; flags |= lo; }

            d = DLG; InputManager_ConstructDefault(&s.in.rec, flags);
            a = SceneContext_GetResourceQueue(io); b = SceneContext_GetDisplayRegs(io); c = SceneContext_GetTaskQueue(io); e = SceneContext_GetEvents(io);
            DlgUpdate(d, &s.in.rec, a, b, c, e, p + 0x380);
        }
        blocked = 0;
        switch (STATE) {
        case 0:
            blocked = 1;
            if (!((FnI *)P(p, 0x358))[3](p + 12)) { void *r = P(p, 0x35C); P(p, 0x35C) = 0; *out = r; goto ret; }
            break;
        case 1:
            blocked = 1;
            if (!Fading(FADER)) { void *r = P(p, 0x35C); P(p, 0x35C) = 0; *out = r; goto ret; }
            break;
        case 2:
            blocked = 1;
            if (func_08050AC0(DLG) == 3) STATE = 0;
            break;
        case 3:
            blocked = 1;
            if (!func_08050AC0(DLG)) { ResetD(&DLG, 0); STATE = 0; }
            break;
        case 4:
            blocked = 1;
            if (func_08050AC0(DLG) == 3) STATE = 0;
            break;
        case 7:
            blocked = 1;
            if (func_08050AC0(DLG) != 6) { func_080E0184(p, func_08050B7C(DLG)); STATE = 0; }
            break;
        case 5:
            { u32 z = Fading(FADER); if (!z) { B(p, 0x3A0) = 1; *SceneContext_GetDisplayRegs(io) &= 0xf0ff; SceneContext_GetDisplayRegs(io)[40] &= 0xff3f; SceneContext_GetDisplayRegs(io)[38] = z; STATE = z; } }
            break;
        case 6:
            { u32 z = Fading(FADER); if (!z) STATE = z; }
            break;
        case 8:
            if (!--H(p, 0x398)) STATE = 0;
            break;
        case 9:
            if (func_08032104(P(p, 0x39C))) { P(p, 0x39C) = 0; STATE = 0; }
            break;
        case 10:
            if (VC0(OBJ, 40, FnB)(OBJ)) STATE = 0;
            break;
        case 11:
            { void *n = VC0(OBJ, 64, FnG)(OBJ, 94); if (!(*(FnB *)(*(u8 **)((u8 *)n + 20) + 60))(n)) STATE = 0; }
            break;
        }
        if (!blocked) { void *input; SetP(&input, SceneContext_GetInput(io)); VC0(OBJ, 12, FnP)(OBJ, &input); }
        if (B(p, 0x3A0)) {
            RVec *v = SceneContext_GetTransferQueue(io);
            { u8 cc = B(p, 0x3A1); u32 h = 0xffff; if (cc) h = 0; PushRecR(v, s.r.w, h, MEM_PALETTE); }
        } else {
            void *v0, *v1, *v2, *v3;
            v0 = SceneContext_GetTransferQueue(io); v1 = SceneContext_GetDisplayRegs(io); v2 = SceneContext_GetResourceQueue(io); v3 = SceneContext_GetTaskQueue(io);
            s.r.w[0] = (u32)v0; s.r.w[1] = (u32)v1; s.r.w[2] = (u32)v2; s.r.w[3] = (u32)v3;
            VC0(OBJ, 16, FnP)(OBJ, &s.r);
        }
        ScreenFade_Update(FADER);
        SceneContext_UpdateFrame(io);
    }
ret:
    return out;
}
