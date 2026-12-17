#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 w[5];} MetaFBB8;
typedef struct {i32 x,y;MetaFBB8 meta;} EntryFBB8;
typedef struct {EntryFBB8 *begin,*end,*unused,*cap;} VecFBB8;
typedef struct {u32 *begin,*end,*unused,*cap;} IdVecFBB8;
extern u16 D_080FB67C[][2];
void *func_0805E568(void*,void*,i32,i32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void*);
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline EntryFBB8 *AllocElems(u32 n) { return n != 0 ? (EntryFBB8 *)Allocate(n * sizeof(EntryFBB8)) : 0; }
static inline EntryFBB8 *UCopy(EntryFBB8 *first, EntryFBB8 *last, EntryFBB8 *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline EntryFBB8 *UFillN(u32 n, EntryFBB8 *first, const EntryFBB8 *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(EntryFBB8 *first, EntryFBB8 *last) { for (; first != last; first++) { } }
static inline void Deallocate(EntryFBB8 *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(VecFBB8 *v, EntryFBB8 *pos, u32 n, const EntryFBB8 *x) { u32 old_size = pos - v->begin; u32 len = old_size + *Max(&old_size, &n); EntryFBB8 *new_start = AllocElems(len); EntryFBB8 *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { EntryFBB8 *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { EntryFBB8 *ec = (EntryFBB8*)(len * sizeof(EntryFBB8) + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBack(VecFBB8 *v, const EntryFBB8 *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, ((volatile VecFBB8*)v)->end, 1, x); } }
static inline i32 emptyPairFBB8(IdVecFBB8*base,IdVecFBB8*endv,i32 n){i32 b=0;if(base[n].begin==endv->end)b=1;return b;}
static inline i32 emptyFBB8(IdVecFBB8*v){i32 b=0;if(v->begin==v->end)b=1;return b;}
static inline u32 *endFBB8(IdVecFBB8*v){return v->end;}
void func_0806F800(u8*p,i32 index){
struct{EntryFBB8 e;MetaFBB8 meta;}l;u16 *pair;i32 y,b;IdVecFBB8 *v;u32 *it;u32 *end;
pair=D_080FB67C[index];y=pair[1];v=(IdVecFBB8*)(p+224+48*index);
b=emptyFBB8(v);
if(!b){i32 x; x=pair[0];it=v->begin;end=v->end;do{func_0805E568(&l.meta,p+160,*it,256);l.e.x=x;l.e.y=y;l.e.meta=l.meta;PushBack((VecFBB8*)(p+208),&l.e);x+=4;it++;b=200;b=201;b=202;b=203;b=204;b=205;}while(it!=end);y+=12;}
if(!emptyPairFBB8(v,v+1,1)){i32 _p0,_p1,_p2,_p3,_p4,_p5,_p6,_p7,_p8,_p9,_p10,_p11,_p12,_p13,_p14,_p15,_p16,_p17,_p18,_p19,_p20,_p21,_p22,_p23,_p24,_p25,_p26,_p27,_p28,_p29,_p30,_p31,_p32,_p33,_p34,_p35,_p36,_p37,_p38,_p39,_p40,_p41,_p42,_p43,_p44,_p45,_p46,_p47,_p48,_p49,_p50,_p51,_p52,_p53,_p54,_p55,_p56,_p57,_p58,_p59,_p60,_p61,_p62,_p63,_p64,_p65,_p66,_p67,_p68,_p69,_p70,_p71,_p72,_p73,_p74,_p75,_p76,_p77,_p78,_p79,_p80,_p81;i32 x; x=pair[0];it=v[1].begin;end=endFBB8(v+1);do{func_0805E568(&l.meta,p+160,*it,256);l.e.x=x;l.e.y=y;l.e.meta=l.meta;PushBack((VecFBB8*)(p+208),&l.e);x+=4;it++;b=200;b=201;b=202;b=203;b=204;b=205;}while(it!=end);y+=12;}
if(!emptyPairFBB8(v,v+2,2)){i32 x; x=pair[0];it=v[2].begin;end=endFBB8(v+2);do{func_0805E568(&l.meta,p+160,*it,256);l.e.x=x;l.e.y=y;l.e.meta=l.meta;PushBack((VecFBB8*)(p+208),&l.e);x+=4;it++;b=200;b=201;b=202;b=203;b=204;b=205;}while(it!=end);y+=12;}
                                   
    
index=100;index=101;index=102;index=103;index=104;index=105;index=106;index=107;index=108;index=109;index=110;index=111;index=112;index=113;index=114;index=115;index=116;
}
