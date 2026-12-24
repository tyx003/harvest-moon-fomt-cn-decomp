/* HMcn semantic names: generated ABI aliases */
#define EntryName_DrawTextBar func_08006250
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
// 0x08006250 —— 名牌登记文字条绘制（cn_fill_011 第 41 函数），中文版
// 来源：美版 src/sub_08006390.cpp（US 0x08006390；CN 364B）
// 映射：sub_0804E7F0->func_0804E604（矩形填充），sub_0804E904->func_0804E718，
//   GetTransferQueue->func_08008918，BuildDmaTransfer->func_08008F14；
//   scene+0x3C2C 不变；窗口内文字 win+0x9F0->win+0x930（-0xC0）
#include "prelude.h"
#include "gbaio.h"
#undef EC
#define EC

typedef struct { i16 a; i32 b, c, d; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
typedef struct { i16 x, y; } Pt;
extern "C" {
extern void *malloc(u32);
extern void free(void *);
extern void *func_080D3378(u32);
extern void * DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
extern Vec * SceneContext_GetTransferQueue(void *);
extern void func_0804E604(u32, void *, i32, i32, i32, i32, i32);
extern void func_0804E718(u32, void *, i32, i32, void *);
}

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

static inline Pt *PtInit(Pt *p, i16 x, i16 y) { p->x = x; p->y = y; return p; }
static inline void Text(u8 *win, i16 w, i16 h, i32 offset, i32 lineBase, void *text) {
    Pt p;
    func_0804E718(*(u32 *)PtInit(&p, w, h), win, offset, lineBase, text);
}
static inline void Transfer(Elem *e, void *src, i32 dest, i32 size) {
    DmaTransfer_BuildCopyDescriptor(e, (i32)src, dest, size);
}
static inline u8 *Window(u8 *scene, i32 fillW, i32 fillH, i32 pal) {
    Pt p1;
    u32 pv;
    u8 *win;

    pv = *(u32 *)PtInit(&p1, 0x1E, 2);
    win = scene + 0x3C2C;
    func_0804E604(pv, win, 0, 0, fillW, fillH, pal);
    Text(win, 0x1E, 2, 0x90, 0, win + 0x930);
    return win;
}

extern "C" EC void EntryName_DrawTextBar(u8 *scene)
{
    u32 tile = 0x780;
    Elem e;
    Vec *v;
    u8 *win = Window(scene, 0x60, 0x10, 0);

    v = (Vec *)SceneContext_GetTransferQueue(scene);
    Transfer(&e, win, MEM_VRAM + tile * 8, tile);
    PushBack(v, &e);
}
