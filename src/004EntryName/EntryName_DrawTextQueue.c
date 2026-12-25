/* HMcn semantic names: generated ABI aliases */
#define EntryName_DrawTextQueue func_080063BC
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
// 0x080063BC —— 对话字体绘制/排队（cn_fill_011 第 37 函数），中文版
// 来源：美版 src/sub_080064FC.c（美版 0x080064FC，888B 同长）
// 映射：sub_080D0228->malloc, sub_080D0290->free, sub_080D3C0C->func_080D3378,
//   sub_08008F20->func_08008F14, GetTransferQueue->func_08008918,
//   Fill4bppTiles->func_0804E5C8, sub_0804E904->func_0804E718；
//   D_080E89E2->gUnk_080E7E0E, D_080E8C48->gUnk_080E8074,
//   D_080E8C60->gUnk_080E8090（case1）/gUnk_080E80AC（case2，CN 用第三张表）；
//   p+0x4637->0x4577, p+0x4600->0x4540；kc=0x34A8
#include "prelude.h"
#include "gbaio.h"
#undef EC
#define EC

typedef struct { i16 a; i32 b, c, d; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *malloc(u32);
extern void free(void *);
extern void *func_080D3378(u32);
extern void * DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
extern i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = malloc(bytes);
    if (p == 0) { p = func_080D3378(bytes); }
    return p;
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
static inline void Deallocate(Elem *p) { if (p != 0) { free(p); } }

static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy(((volatile Vec *)v)->begin, pos, new_finish);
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

static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { lblV: *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}

extern void * SceneContext_GetTransferQueue(void *);
extern void func_0804E5C8(u32, void *, u32);
extern void func_0804E718(u32, void *, i32, i32, void *);
extern u8 gUnk_080E7E0E[];
extern u8 gUnk_080E8074[];
extern u8 gUnk_080E8090[];
extern u8 gUnk_080E80AC[];
typedef struct { u16 x, y; } Size64;
static inline Size64 *size64(Size64 *s, u16 x, u16 y) { s->x = x; s->y = y; return s; }
#define HZ(x) (((u32)(u16)(u32)(x)) >> 16)
static inline void Queue(Vec *v, Elem *e0, u8 *src, u32 off, u32 size) { Elem *e; DmaTransfer_BuildCopyDescriptor(e0, (i32)src, MEM_VRAM + off, size); e = e0; e0 = 0; PushBack(v, e); }

EC void EntryName_DrawTextQueue(u8 *p)
{
    Elem e;
    Size64 a, b, c, d, f, g;
    u32 i, size, end;
    u32 offset;
    i32 lang;
    void *text;
    u32 kc;

    kc = 0x34A8;
    if (!p[0x4577])
        return;
    for (i = 1; i <= 6;) {
        offset = i * 0x784;
        { u8 *t = (u8 *)(offset + (u32)p); func_0804E5C8(*(u32 *)size64(&a, 30, 2), t += 12, 0); }
        do { do { do { lang = *(i32 *)(p + 0x4540); } while (0); } while (0); } while (0);
        { u8 *t = (u8 *)(offset + (u32)p);
          text = gUnk_080E7E0E + 1 + (i * 31 + 186 * lang);
          func_0804E718(*(u32 *)size64(&b, 30, 2), t += 12, 0, 0, text); }
        size = 0x780;
        Queue(SceneContext_GetTransferQueue(p), &e, ({ u8 *t = (u8 *)(offset + (u32)p); t += 12; t; }), i * size, size);
        i++;
        end = size << 3;
        end += HZ(end);
    }
    { u8 *t; u32 sz = *(u32 *)size64(&c, 30, 2); t = (u8 *)p + kc; func_0804E5C8(sz, t, 0); t = 0; }
    switch (*(i32 *)(p + 0x4540)) {
    case 0: { u8 *t; void *tx = gUnk_080E8074; t = (u8 *)p + kc; func_0804E718(*(u32 *)size64(&d, 30, 2), t, 24, 0, tx); t = 0; } break;
    case 1: { u8 *t; void *tx = gUnk_080E8090; t = (u8 *)p + kc; func_0804E718(*(u32 *)size64(&f, 30, 2), t, 24, 0, tx); t = 0; } break;
    case 2: { u8 *t; void *tx = gUnk_080E80AC; t = (u8 *)p + kc; func_0804E718(*(u32 *)size64(&g, 30, 2), t, 24, 0, tx); t = 0; } break;
    }
    Queue(SceneContext_GetTransferQueue(p), &e, (u8 *)p + kc, 7 * size, size);
    p[0x4577] = 0;
}
