/* HMcn semantic names: generated ABI aliases */
#define EntryName_InputBuildGraphics func_08005BB0
#define EntryName_DrawTextQueue func_080063BC
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
// 0x08005BB0 —— 名牌场景画面构建（cn_fill_011 第 34 函数），中文版
// 来源：美版 src/sub_08005CF0.c（美版 0x08005CF0，1220B；CN 1224B +4）
// 映射：sub_080D0228->malloc, sub_080D0290->free, sub_080D3C0C->func_080D3378,
//   BuildDmaTransfer->func_08008F14, GetTransferQueue->func_08008918,
//   GetDisplayRegs->func_08008920, GetSceneInput->func_080088E4,
//   GetSceneResQueue->func_08008928, GetSceneTaskQueue->func_08008948,
//   GetSceneEvents->func_08008954, UpdateDialogWindow->func_08050AC8,
//   CopyMemoryDma3->func_08008E6C, FillMemoryDma3->func_08008EC0,
//   Fill4bppTiles->func_0804E5C8, sub_0804E904->func_0804E718,
//   sub_08051334->func_080510AC, sub_080064FC->func_080063BC；
//   D_080F9FBC/9FC0/9FC4->gUnk_080F97CC/97D0/97D4, D_080E8C40->gUnk_080E806C；
//   偏移 -0xC0：0x45FC->0x453C, 0x4600->0x4540, 0x4637->0x4577,
//   0x45F8->0x4538, 0x45F0->0x4530
// 匹配形状：func_080510AC 调用后的 12 条死赋值（zero=1..12）不产生机器码，
// 作用是把 GCSE 表达式哈希桶数 251 推到 257，使 &e/&c/p+kc 三个溢出缓存的
// regno 次序旋成 ROM 的槽序（0x40/0x44/0x48 = p+kc/&e/&c）。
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
extern Vec * SceneContext_GetTransferQueue(void *);
extern u16 * SceneContext_GetDisplayRegs(void *);
extern i32 SceneContext_GetInput(void *);
extern i32 SceneContext_GetResourceQueue(void *);
extern i32 SceneContext_GetTaskQueue(void *);
extern i32 SceneContext_GetEvents(void *);
extern u32 func_08050AC8(void *, i32, i32, i32, i32, i32, void *);
extern void DmaTransfer_CopyMemoryDma3(const void *, u32, u32);
extern void DmaTransfer_FillMemoryDma3(i32, u32, u32);
extern void func_0804E5C8(u32, void *, u32);
extern void func_0804E718(u32, void *, i32, i32, void *);
extern void func_080510AC(u32, i32, i32, i32, i32, i32, i32);
extern void EntryName_DrawTextQueue(void *);
extern u32 gUnk_080F97CC;
extern u32 gUnk_080F97D0;
extern u32 gUnk_080F97D4;
extern u8 gUnk_080E806C[];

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

static inline void Queue(Vec *v, Elem *e0, u8 *src, u32 off, u32 size) { Elem *e; DmaTransfer_BuildCopyDescriptor(e0, (i32)src, MEM_VRAM + off, size); size = 0; e = e0; PushBack(v, e); }
typedef struct { u16 x, y; } Size;
static inline Size *MkSize(Size *s, u16 x, u16 y) { s->x = x; s->y = y; return s; }

static inline void SetFlag(u8 *q, u32 v) { *q = v; }
#define HZ(x) (((u32)(u16)(u32)(x)) >> 16)
#define SETR(off, val) { u16 *r = SceneContext_GetDisplayRegs(p); u16 *t = &l.value; *t = (val); r[(off) / 2] = *t; }

EC void EntryName_InputBuildGraphics(u8 *p)
{
    Size a, b, c, d;
    i32 zero;
    u32 i, j;
    u16 *map;
    i32 t; u32 tile; u32 off; u32 kc;

    kc = 0x43B0;
    DmaTransfer_CopyMemoryDma3((const void *)gUnk_080F97CC, (MEM_VRAM + 0x4B00), gUnk_080F97D0);
    DmaTransfer_CopyMemoryDma3((const void *)gUnk_080F97D4, MEM_PALETTE, 32);
    {
        struct { u16 value; u16 pad; struct { u8 q[3]; } z[0]; } l;
        { u16 *r = SceneContext_GetDisplayRegs(p); u16 *t = &l.value; *t = 0x1740; zero = 0; r[0] = *t; }
        SETR(10, 0x1841)
        SETR(12, 0x1F02)
    }
    func_080510AC((MEM_VRAM + 0xF800), 0, 0, 30, 20, 600, zero);
    { zero = 1; zero = 2; zero = 3; zero = 4; zero = 5; zero = 6; zero = 7; zero = 8; zero = 9; zero = 10; zero = 11; zero = 12; }
    DmaTransfer_FillMemoryDma3(-1, (MEM_VRAM + 0xC000), 0x800);
    for (i = 0; i < 20; i++) {
        for (j = 0, off = i * 64, map = (u16 *)((MEM_VRAM + 0xC000) + off); j < 30; j++) map[j] = 0x1A2; j += HZ(off);
    }
    for (j = 10; j < 16; j++) { ((u16 *)(MEM_VRAM + 0xC040))[j] = j; ((u16 *)(MEM_VRAM + 0xC080))[j] = j + 30; }
    for (j = 3; j < 27; j++) { ((u16 *)(MEM_VRAM + 0xC440))[j] = j + 0x1A4; ((u16 *)(MEM_VRAM + 0xC480))[j] = j + 0x1C2; }
    for (i = 4; i < 16; i++) {
        for (j = 0, off = i * 64, map = (u16 *)((MEM_VRAM + 0xC000) + off); j < 30; j++) map[j] = (i - 2) * 30 + j;
    }
    for (j = 18; j < 30; j++) { ((u16 *)(MEM_VRAM + 0xC040))[j] = j + 0x1E0; ((u16 *)(MEM_VRAM + 0xC080))[j] = j + 0x1FE; }
    if (*(i32 *)(p + 0x453C) != 0) {
        for (j = 4; j < 10; j++) { ((u16 *)(MEM_VRAM + 0xC040))[j] = j + 0x218; ((u16 *)(MEM_VRAM + 0xC080))[j] = j + 0x21E; }
    }
    DmaTransfer_FillMemoryDma3(0, 0x06FFC000, 32);
    func_0804E5C8(*(u32 *)MkSize(&a, 30, 2), p + 12, 0);
    { void *s = gUnk_080E806C; func_0804E718(*(u32 *)MkSize(&b, 30, 2), p + 12, 80, 0, s); }
    {
        Elem e;
        { Queue(SceneContext_GetTransferQueue(p), &e, p + 12, 0, 0x780); }
    }
    tile = 0x780; *(i32 *)(p + 0x4540) = 0;
    SetFlag(p + 0x4577, 1);
    EntryName_DrawTextQueue(p);
    func_0804E5C8(*(u32 *)MkSize(&c, 6, 2), p + kc, 0);
    { i32 w2 = *(i32 *)(p + 0x453C); if (w2 != 0) {
        func_0804E718(*(u32 *)MkSize(&d, 6, 2), p + kc, 0, 0, (void *)w2);
    } }
    {
        Elem e2;
        Queue(SceneContext_GetTransferQueue(p), &e2, p + kc, tile * 9, 0x180);
    }
    {
        void *w = *(void **)(p + 0x4538);
        i32 input = SceneContext_GetInput(p);
        i32 res = SceneContext_GetResourceQueue(p);
        i32 disp = (i32)SceneContext_GetDisplayRegs(p);
        i32 task = SceneContext_GetTaskQueue(p);
        i32 ev = SceneContext_GetEvents(p); u8 *f = p + 0x4530;
        func_08050AC8(w, input, res, disp, task, ev, f);
    }
}
