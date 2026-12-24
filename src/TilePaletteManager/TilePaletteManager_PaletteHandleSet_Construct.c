/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_PalettePool_RetainHandle func_08007464
#define TilePaletteManager_PaletteHandleSet_Construct func_08007580
// WVFX_TC: D:/HMcnDecom/DSHworkspace/Toolkit/workbench/work/tc_old
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 a; u32 b; } Elem;              /* PalettePoolRef entry */
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; Elem *current; } Vec;
extern void *func_080CFA7C(i32);   /* heap allocate */
extern void func_080CFAE4(void *); /* heap func_080CFAE4 */
extern void *sub_080D3C0C(i32);   /* allocate retry on failure */
void *func_080005D4(u32);void TilePaletteManager_PalettePool_Construct(void*);u32 TilePaletteManager_PalettePool_RetainHandle(void*,u32);void TilePaletteManager_PalettePool_ReleaseHandle(void*,u32);void TilePaletteManager_PalettePool_Release(void*,i32);u32 TilePaletteManager_PalettePool_AllocHandle(void*);void func_080D6570(void*,u8);
static inline void CopyElem(Elem *d,const Elem *s){if(d){TilePaletteManager_PalettePool_Construct(d);d->b=TilePaletteManager_PalettePool_RetainHandle(d,s->b);}}
static inline void InitTail(u8 *p){*(u32 *)(p+4)=0;}
static inline void InitVec(Vec *v){v->begin=0;v->end=0;InitTail((u8*)v+8);}

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = sub_080D3C0C(bytes); }
    return p;
}
static inline Elem *AllocElems(u32 n) { return n != 0 ? (Elem *)Allocate(n * 8) : 0; }
static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) {
    for (; first != last; first++, result++) {
        CopyElem(result,first);
    }
    return result;
}
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        CopyElem(first,x);
    }
    return first;
}
static inline void Destroy(Elem *first, Elem *last) {
    for (; first != last; first++) { TilePaletteManager_PalettePool_ReleaseHandle(first,first->b);TilePaletteManager_PalettePool_Release(first,2); }
}
static inline void Deallocate(Elem *p) { if (p != 0) { func_080CFAE4(p); } }

/* STL-style insert with reallocation: growth length = size + max(size, n). */
static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy(v->begin, pos, new_finish);
    if (n == 1) {
        CopyElem(new_finish,x);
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
        CopyElem(v->end,x);
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}

/* Build a vector of *count freshly allocated palette-pool references and
 * store it through `out` (returns out). The 20-byte vector (operator new:
 * begin/end/unused/cap plus a `current` cursor at +0x10) is initialized
 * empty, reserved for *count entries, then one PalettePoolRef per count is
 * constructed (func_08007130 + func_08007374), pushed into the
 * vector as an owned copy, and the stack temporary released again. The
 * cursor starts at the first entry: the renderer walks it round-robin when
 * reusing palette handles. */
void **TilePaletteManager_PaletteHandleSet_Construct(void **const out,u8 *count) {
 Vec *refs;u8 remaining;
 refs=func_080005D4(20);InitVec(refs);
 remaining=*count;func_080D6570(refs,remaining);remaining--;
 while(remaining!=255){
 struct {u32 pad;Elem e;} tmp;
 TilePaletteManager_PalettePool_Construct(&tmp.e);tmp.e.b=TilePaletteManager_PalettePool_AllocHandle(&tmp.e);
 PushBack(refs,&tmp.e);
 TilePaletteManager_PalettePool_ReleaseHandle(&tmp.e,tmp.e.b);TilePaletteManager_PalettePool_Release(&tmp.e,2);remaining--;
 }
 refs->current=refs->begin;*out=refs;return out;
}
