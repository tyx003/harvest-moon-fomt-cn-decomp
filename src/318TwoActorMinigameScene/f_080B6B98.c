/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
void func_0804E5C8(u32 size, void *dest, u32 color);
#undef EC

typedef struct { i16 a; i32 b, c, d; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
extern void *DmaTransfer_BuildCopyDescriptor(void *, i32, i32, i32);
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
extern i32 ResolveTileSlot(void *, i32);

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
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
static inline void Deallocate(Elem *p) { if (p != 0) { func_080CFAE4(p); } }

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



static inline Elem *Id(Elem *p) { return p; }
static inline Elem *UCopy2(Elem *first, Elem *last, Elem *result) {
    for (; first != Id(last); first++, result++) {
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline Elem *UFillN2(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
    }
    return first;
}
static inline void Destroy2(Elem *first, Elem *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate2(Elem *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void FillInsert2(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy2(((volatile Vec*)v)->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN2(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy2(v->begin, l); }
    Deallocate2(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void PushBack2(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert2(v, v->end, 1, x);
    }
}



extern void SceneContext_SetDisplayFlagAndWait(void*);
extern void *SceneContext_GetDisplayRegs(void*);
extern Vec *SceneContext_GetTransferQueue(void*);
extern void func_080D07E4(void*,void*);
extern void DmaTransfer_FillMemoryDma3(u32,void*,u32);
extern void DmaTransfer_CopyMemoryDma3(void*,void*,u32);
extern void *func_080BBC88(void*,i32,i32,void*);
extern void func_0804E780(u32,void*,i32,i32,void*,i32,i32);
extern u8 D_084B3734[],D_084B3798[],D_084B3840[],D_084B3F4C[];
typedef struct {u16 x,y;} Size;
static inline Size *MakeSize(Size *p,u16 x,u16 y){p->x=x;p->y=y;return p;}
#define H(p,o) (*(u16*)((u8*)(p)+(o)))
static inline u8 *Buffer(u8*p){return p+4;}
void func_080B6B98(u8 *o,i32 tile){
union {Elem e;struct {u16 scratch;Elem e1;} first;} tmp;
i32 i,off,two,eight,next;u16 zero;u8 *buf;void *data;Vec *v;u16 *pal;void *regs;
SceneContext_SetDisplayFlagAndWait(o);
func_080D07E4(D_084B3734,(void*)(MEM_VRAM + 0xF000));
func_080D07E4(D_084B3798,(void*)(MEM_VRAM + 0xF800));
func_080D07E4(D_084B3840,(void*)MEM_VRAM);
DmaTransfer_FillMemoryDma3(0,(void*)(MEM_VRAM + 0xBFE0),32);
DmaTransfer_CopyMemoryDma3(D_084B3F4C,(void*)MEM_PALETTE,512);
{u16 *q=(u16*)SceneContext_GetDisplayRegs(o); u16 *t=&H(&tmp.e,0); *t=0x1640; zero=0; q[0]=*t;}
{u16 *q=(u16*)SceneContext_GetDisplayRegs(o); u16 *t=&H(&tmp.e,0); *t=0x1f41; q[5]=*t;}
{u16 *q=(u16*)SceneContext_GetDisplayRegs(o); u16 *t=&H(&tmp.e,0); *t=0x1e42; q[6]=*t;}
{u16 *q=(u16*)SceneContext_GetDisplayRegs(o); u16 *t=&H(&tmp.e,0); *t=zero; q[10]=*t;}
{u16 *q=(u16*)SceneContext_GetDisplayRegs(o); u16 *t=&H(&tmp.e,0); *t=zero; q[11]=*t;}
{u32 z=HZ(o);pal=(u16*)(MEM_PALETTE + 0x200);*pal++=0x3e0;*pal++=0xfffe;*pal=0x7f34;
i=zero;if(z){o=(u8*)pal;}o=(u8*)((u32)o+HZ(o));}
for(;i<=2;i++) {
Size a,b;
off=i*260;
buf=(u8*)(off+(u32)o);func_0804E5C8(*(u32*)MakeSize(&a,4,2),buf+=0xf0,0);
two=i*2;data=func_080BBC88(o,2,two,o+0x9e);
buf=(u8*)(off+(u32)o);func_0804E780(*(u32*)MakeSize(&b,4,2),buf+=0xf0,0,0,data,0,1);
{Vec *t0=SceneContext_GetTransferQueue(o);
off+=(u32)o;off+=0xf0;eight=i*8;{i32 sum=eight+tile;i32 a2;v=t0;a2=(sum<<5)+(MEM_VRAM + 0x10000);DmaTransfer_BuildCopyDescriptor((Elem*)((u8*)&tmp+HZ(a2)+4),off,a2,256);}}
PushBack(v,&tmp.first.e1);
{
Size c,d;i32 off2,two2,eight2;
off2=i*260;
buf=(u8*)(off2+(u32)o);buf+=0x3f8;func_0804E5C8(*(u32*)MakeSize(&c,4,2),buf+=4,0);
two2=i*2;data=func_080BBC88(o,2,two2,o+0xde);
buf=(u8*)(off2+(u32)o);buf+=0x3f8;{i32 one=1;func_0804E780(*(u32*)MakeSize(&d,4,2),buf+=4,0,0,data,0,one);}
{Vec *v2;Vec *t0=SceneContext_GetTransferQueue(o);
off2+=(u32)o;off2+=0x3f8;off2+=4;eight2=i*8;v2=t0;{i32 sum;i32 sh;sum=eight2+tile;sh=sum<<5;sum=sh+(MEM_VRAM + 0x10300);DmaTransfer_BuildCopyDescriptor(&tmp.e,off2,sum,256);}
PushBack2(v2,&tmp.e);}
}
}
 buf=(void *)100; buf=(void *)101; buf=(void *)102; buf=(void *)103; buf=(void *)104; buf=(void *)105; buf=(void *)106; buf=(void *)107; buf=(void *)108;
    }
