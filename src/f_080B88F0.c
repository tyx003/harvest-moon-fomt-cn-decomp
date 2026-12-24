/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

#define HZ(x) (((u32)(u16)(u32)(x))>>16)

typedef struct { u32 w[4]; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
typedef struct { void *p; u16 n, pad; } Res;
typedef struct { Res r[4]; } Frame;
typedef struct { u16 x, y, a, b, c; u32 d; u8 e, f; u32 g; u8 h; } Draw;
typedef struct { u32 a; i32 b; } Handle;

typedef struct {
    i32 prev;       /* 0x00 (0x6C) */
    i32 state;      /* 0x04 (0x70) */
    i32 old;        /* 0x08 (0x74) */
    i32 cur;        /* 0x0C (0x78) */
    u8 pad1[0xE];   /* 0x10..0x1D */
    u16 x;          /* 0x1E (0x8A) */
    u16 y;          /* 0x20 (0x8C) */
    u8 pad2[7];     /* 0x22..0x28 */
    u8 c;           /* 0x29 (0x95) */
    u16 y2;         /* 0x2A (0x96) */
    u8 pad3[5];     /* 0x2C..0x30 */
    u8 flag;        /* 0x31 (0x9D) */
    u8 pad4[0xE];   /* 0x32..0x3F */
} Item;

typedef struct {
    u8 pad0[0x6C];
    Item items[27];     /* 0x6C..0x72B */
    Handle handles[15]; /* 0x72C..0x7A3 */
    void *anims[2];     /* 0x7A4..0x7AB */
    Draw *draws[2];     /* 0x7AC..0x7B3 */
} Obj;

extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
extern void *DmaTransfer_BuildCopyDescriptor(void *, void *, i32, i32);
extern i32 TilePaletteManager_PalettePool_HandleToIndex(void *, i32);
extern Vec *SceneContext_GetTransferQueue(void *);
extern void *SceneContext_GetResourceQueue(void *);
extern u8 func_0805E634(void *);
extern void func_0805E6E0(void *, void *, u32, Draw *);
extern u16 func_080B87E0(void *, i32, i32, u8);
extern void func_0805E5A4(void *, i32);

static inline u32 ResSize(Res *r) { return r->p ? r->n : 0; }
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    return p ? p : func_080D3378(bytes);
}
static inline Elem *AllocElems(u32 n) { return n != 0 ? (Elem *)Allocate(n * 16) : 0; }
static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void Destroy(Elem *first, Elem *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate(Elem *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy(v->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline i32 GetHandleIdx(Obj *o, u8 idx) {
    Handle *h = (Handle *)((u8 *)o + idx * 8 + 0x72C);
    return TilePaletteManager_PalettePool_HandleToIndex(h, h->b);
}

static inline Elem *MakeUp(Elem *e, void *a, i32 b, i32 c) { DmaTransfer_BuildCopyDescriptor(e, a, b, c); return e; }
static inline Elem *MakeUpTile(Elem *e, Res *r, u32 tile, i32 base) {
    u32 sz = ResSize(r);
    DmaTransfer_BuildCopyDescriptor(e, r->p, (tile << 5) + base, sz);
    return e;
}
static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}

static inline void PushDma(Vec *v, Elem *e, void *p, i32 tile, i32 base, u32 sz) {
    PushBack(v, MakeUp(e, p, (tile << 5) + base, sz));
}

static inline Frame GetFrame(u8 *p) {
    void *res = *(void **)p;
    u32 *vt = *(u32 **)res;
    u32 index = *(u16 *)(p + 12);
    index *= 4;
    return ((Frame (*)(void *, u16))vt[4])(res, *(u16 *)(*(u8 **)(p + 4) + index));
}

void func_080B88F0(Obj *o, u8 idx, i32 tile)
{
    Frame frame;
    Draw d;
    Elem e;
    Vec *v;
    u32 val;

    if (o->items[idx].cur != o->items[idx].old || o->items[idx].state != o->items[idx].prev) {
        o->items[idx].cur = o->items[idx].old;
        o->items[idx].state = o->items[idx].prev;
        func_0805E5A4(*(void **)((u8 *)o + idx * 4 + 0x7A4), func_080B87E0(o, o->items[idx].prev, o->items[idx].old, idx));
    }

    {
        u32 flag = o->items[idx].flag != 0;
        flag |= (func_0805E634(*(void **)((u8 *)o + idx * 4 + 0x7A4)) >> 1) & 1;
        o->items[idx].flag = flag;
        frame = GetFrame(*(u8 **)((u8 *)o + (flag >> 2) + idx * 4 + 0x7A4));
    }
    d.x = 0;
    d.y = 0;
    d.a = 0;
    d.b = 0;
    d.c = 0;
    d.d = 0;
    d.e = 0;
    d.f = 0;
    d.g = 0;
    d.h = 0;
    {
        i32 pv;
        do {
            d = **(Draw **)((u8 *)o + ((u32)(u8)(u32)o >> 8) + idx * 4 + 0x7AC);
            d.x = o->items[idx].x >> 8;
            pv = o->items[idx].prev;
        } while (0);
        if (pv != 5) {
            d.y = o->items[idx].y >> 8;
        } else {
            d.y = o->items[idx].y2 >> 8;
        }
    }
    d.b = val = tile + idx * 4;
    {
        Handle *h = (Handle *)((u32)(idx * 8) + (u32)o + 0x72C);
        d.a = TilePaletteManager_PalettePool_HandleToIndex(h, h->b);
    }
    d.h = 1;
    d.c = o->items[idx].c;
    {
        void *q = SceneContext_GetResourceQueue(o);
        void *q0 = frame.r[0].p;
        void *qq = q0;
        Res *r0 = &frame.r[0];
        u32 n0 = 0;
        if (qq) { n0 = r0->n; }
        do { func_0805E6E0(q, qq, n0, &d); } while (0);
    }
    if (o->items[idx].flag) {
        {
            Vec *v0 = SceneContext_GetTransferQueue(o);
            Res *r1 = &frame.r[1];
            void *p1 = r1->p;
            u32 sz1 = 0;
            if (p1) { sz1 = r1->n; }
            PushDma(v0 + HZ(sz1), &e, p1, val, (MEM_VRAM + 0x10000), sz1);
        }
        {
            Vec *v2 = SceneContext_GetTransferQueue(o);
            void *p2 = frame.r[2].p;
            i32 idx2 = GetHandleIdx(o, idx);
            u32 sz2 = ResSize(&frame.r[2]);
            PushDma(v2 + HZ(p2), &e, p2, idx2, (MEM_PALETTE + 0x200), sz2);
        }
        o->items[idx].flag = 0;
    }
 val=100; val=101; val=102; val=103; val=104;
    }
