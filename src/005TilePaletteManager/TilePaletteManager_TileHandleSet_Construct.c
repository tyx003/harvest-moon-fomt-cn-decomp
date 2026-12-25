/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_Unresolved_08007CE0 func_08007CE0
#define TilePaletteManager_TileHandleSet_Construct func_08008198
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 a; u32 b; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; Elem *current; } Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *sub_080D3C0C(i32);
void *func_080005D4(u32);void TilePaletteManager_TilePool_Construct(void*);u32 TilePaletteManager_Unresolved_08007CE0(void*,u32);void TilePaletteManager_TilePool_ReleaseHandle(void*,u32);void TilePaletteManager_Unresolved_080079F0(void*,i32);u32 TilePaletteManager_TilePool_AllocHandle(void*,u32);void func_080D6EE4(void*,u8);
static inline void CopyElem(Elem *d,const Elem *s){if(d){TilePaletteManager_TilePool_Construct(d);d->b=TilePaletteManager_Unresolved_08007CE0(d,s->b);}}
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
    for (; first != last; first++) { TilePaletteManager_TilePool_ReleaseHandle(first,first->b);TilePaletteManager_Unresolved_080079F0(first,2); }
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

static inline void **SetOut(void **out,void *p){*out=p;return out;}
/* Allocate eight handle vectors and populate each with count minus one entries. */
void **TilePaletteManager_TileHandleSet_Construct(void **const out,u8 *counts) {
 Vec *array;Vec *vector;Vec *cursor; i32 remaining;u32 group;u8 count;
 array=func_080005D4(160);cursor=array;remaining=7;
 do {InitVec(cursor);cursor++;remaining--;}while(remaining!=-1);
 for(group=0;group<8;){
 u32 next;
 {u8 *countPtr;countPtr=counts+group;vector=(Vec *)(group*20+(u32)array);count=*countPtr;}func_080D6EE4(vector,count);
 count--;next=group+1;
 while(count!=255){
 struct {u32 pad;Elem e;} temp;
 TilePaletteManager_TilePool_Construct(&temp.e);temp.e.b=TilePaletteManager_TilePool_AllocHandle(&temp.e,group);
 PushBack(vector,&temp.e);
 TilePaletteManager_TilePool_ReleaseHandle(&temp.e,temp.e.b);TilePaletteManager_Unresolved_080079F0(&temp.e,2);count--;
 }
 vector->current=vector->begin;group=next;
 }
 return SetOut(out,array);
}
