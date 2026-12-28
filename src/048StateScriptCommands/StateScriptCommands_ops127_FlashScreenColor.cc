/* HMcn semantic names: generated ABI aliases */
#define StateScriptCommands_ops127_FlashScreenColor func_080145D0
#include "prelude.h"
#include "gbaio.h"

extern "C" {
typedef struct { i16 a; i32 b, c, d; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *sub_080D0228(i32);
extern void sub_080D0290(void *);
extern void *sub_080D3C0C(i32);
extern void *sub_08008F20(void *, i32, i32, i32);
extern i32 ResolveTileSlot(void *, i32);

struct Screen {u8 pad[0xea];u8 active;u8 unused;u16 color;void Enable(){active=1;}void SetColor(u16 v){color=v;}};
struct Control {u16 flags;u8 pad[14];u16 x;};
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = sub_080D0228(bytes);
    if (p == 0) { p = sub_080D3C0C(bytes); }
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
static inline void Deallocate(Elem *p) { if (p != 0) { sub_080D0290(p); } }

static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy(((volatile Vec*)v)->begin, pos, new_finish);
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
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}



extern void *D_08008F68(void*,u32,i32,i32);
static inline void Build(Elem *e,u32 val,i32 dst,i32 n){D_08008F68(e,val,dst,n);}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define H(p,o) (*(u16*)((u8*)(p)+(o)))
static inline void *Id(void *p) { return p; }
static inline void PushRec(Vec *v0,Elem *t,u32 h,i32 k,i32 n){Vec *v=v0;const Elem *x;D_08008F68(t,h,k,n);x=(const Elem*)Id(t);if(v0->end!=v0->cap){if(v0->end!=0){*v0->end=*x;}v0->end++;}else{FillInsert(v,v0->end,1,x);}}
static inline void PushRecT(Vec *v0,Elem *t,u32 h,u32 tl,u32 kv,i32 n){Vec *v=v0;const Elem *x;D_08008F68(t,h,(tl<<5)+kv,n);x=(const Elem*)Id(t);if(v0->end!=v0->cap){if(v0->end!=0){*v0->end=*x;}v0->end++;}else{FillInsert(v,v0->end,1,x);}}
static inline void SetHalf(u16 *dst,u16 *scratch,u16 v){*scratch=v;*dst=v;}
#define W(p,o) (*(i32*)((u8*)(p)+(o)))
typedef union { u32 v; u16 h; struct { u8 q[3]; } e[0]; } Scr;
void StateScriptCommands_ops127_FlashScreenColor(u8 *o,u16 color){
u8 *p;Control *ctrl;u32 tilebase,palbase,mapbase;u32 val;u32 tileidx=3,palidx=0,mapidx=31;u32 k1e8=0x1e8,kvr=MEM_VRAM;

p=*(u8**)(o+4);
((Screen*)p)->Enable();((Screen*)p)->SetColor(color);ctrl=(Control*)(p+0x10);{u32 f=ctrl->flags;ctrl->flags=f|0x100;}
{Scr sc;Elem e1;
SetHalf((u16*)(p+0x18),(u16*)&sc,0x1f0c);
*(volatile u16*)&sc=0;ctrl->x=0;
*(volatile u16*)&sc=0;H(p,0x22)=0;
PushRec((Vec*)p,&e1,H(p,0xec),(MEM_PALETTE + 0x2),2);
}

#define tilebase (tileidx<<9)
#define palbase (palidx<<12)
#define mapbase (mapidx<<11)


{Elem e;
{u32 hh=0x11111111;PushRecT((Vec*)p,&e,hh,tilebase+k1e8,kvr,0x20);}
{u16 v16=(palbase&0xf000)|k1e8;val=v16;}
PushRec((Vec*)p,&e,val|(val<<16),mapbase+kvr,0x500);
{u16 *ep=(u16*)&e;*ep=0x3e41;H(p,0x60)=*ep;{u32 zz;p[0xee]=(zz=0,0x10);{u32 hv=0x1010;*ep=hv;H(p,0x62)=hv;}p[0xef]=zz;}}W(p,0x9c)=0x1a;
} val=100; val=101; val=102; val=103; val=104; val=105; val=106; val=107; val=108; val=109; val=110; val=111; val=112; val=113; val=114; val=115; val=116; val=117; val=118;
     val=100; val=101;
    }
}
