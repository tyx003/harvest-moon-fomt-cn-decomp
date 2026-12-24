/* HMcn semantic names: generated ABI aliases */
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
extern u32 D_08106ED0[],D_08106EDC[],D_08106EE8[],D_08106EF4[],D_08106F00[];
extern u8 D_08106C5C[],D_08106C68[],D_08106C74[],D_08106C80[],D_08106C8C[],D_08106C94[],D_08106C9C[],D_08106CA4[];
extern u8 D_08106CB0[],D_08106CBC[],D_08106CC8[],D_08106CD4[],D_08106CE0[],D_08106CEC[],D_08106CF8[],D_08106D04[];
extern u8 D_08106D10[],D_08106D1C[],D_08106D28[],D_08106D34[],D_08106D40[];
typedef struct { i32 a,b,c,d; } Elem;
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);
extern void func_080A54E8(void *, const void *, i32, Vec *);
typedef struct { u8 data[0x20]; u16 width,height; } MapDefinition;
extern MapDefinition *func_080A40D0(i32);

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
static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { lblV: *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}
static inline void Upload(Vec *out,const void *source,u32 destination,u32 length) {
    Elem e; DmaTransfer_BuildCopyDescriptor(&e,(i32)source,destination,length);PushBack(out,&e);
}
typedef struct { u8 frame,active,pad[2]; } Anim;
static inline void animA(u8 *p,Anim *a,const u8 *d,Vec *v) {
 u16 n; u32 done;
 if(a->active) {a->active=0;func_080A54E8(p,d,a->frame,v);n=*(u16*)(*(u8**)(d+4)+2);done=0;if(++a->frame==n)done=1;if(done)a->frame=0;}
}
#define timerA(p,d,v) { if((p)[0x58]) {if(--(p)[0x58]==0)func_080A54E8(p,d,0,v);else if((p)[0x58]==10)func_080A54E8(p,d,1,v);} }
static inline u8 *P6C(u8 *p){u8 *q=p+0x6C;return q;}
static inline u16 bgcnt(u32 bank){return ((bank<<8)&0x1F00)|0x40;}
static inline u16 *R16(u8 *io,u32 a){u32 ra=a-REG_BASE;return (u16*)(io+ra);}
#define REG16(io,a) (*R16(io,a))
void func_080A4988(u8 *p,Vec *v,u8 *io,u8 *cb) {
 u16 tmp;
 if(p[0x29]) {
  u32 d1,d2; MapDefinition *info; i32 x,y; u32 width; i32 index; u32 i; u32 *out; u32 off; u16 *t; u16 **layers;
  info=func_080A40D0(*(i32*)(p+4));
  x=*(i16*)(p+10);y=*(i16*)(p+14);width=info->width;index=x/8+y/8*width;
  for(i=0;i<3;i++) {
   u16 *tiles;
   out=(u32*)(p+0x68)+i*2; off=(u32)out-(u32)p-0x68;
   layers=(u16**)(p+16); t=&tmp; tiles=*(u16**)((u32)layers+(i<<2));
   d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;d1=d2^i;d2=d1^x;
   if(tiles) {
    u32 addr=D_08106EE8[i],flags=D_08106EDC[i],bank=D_08106ED0[i];
    flags|=bgcnt(bank); *t=flags;
    REG16(io,addr)=*t;
    {u32 a2=D_08106EF4[i]; tmp=x%8; REG16(io,a2)=tmp;}
    {u32 a3=D_08106F00[i]; tmp=y%8; REG16(io,a3)=tmp;}
    *out=(u32)(tiles+index);
    *(u32*)(P6C(p)+off)=MEM_VRAM+(bank<<11);
   } else *out=(u32)tiles;
  }
  {u8 z=0; *(u16*)(p+0x80)=width;
  ((void(*)(void*,void*))(*(void***)(cb+8))[4+HZ(cb[12])+HZ(cb[13])+HZ(cb[14])+HZ(cb[15])+HZ(cb[16])+HZ(cb[17])+HZ(cb[18])+HZ(cb[19])])(cb,p+0x5C);
  p[0x29]=z;}
 }
 if(p[0x28]) {((void(*)(void*,void*))(*(void***)(p+0x90))[7])(p,v);p[0x28]=0;}
 if(p[0x2A]) {
  Upload(v,*(void**)(p+0x24),(MEM_PALETTE + 0x20),480);
  p[0x2A]=0;
 }
 switch(*(u32*)(p+4)) {
 case 14:animA(p,(Anim*)(p+0x40),D_08106CD4,v);animA(p,(Anim*)(p+0x44),D_08106CE0,v);animA(p,(Anim*)(p+0x48),D_08106CEC,v);break;
 case 15:animA(p,(Anim*)(p+0x40),D_08106CF8,v);animA(p,(Anim*)(p+0x44),D_08106D04,v);animA(p,(Anim*)(p+0x48),D_08106D10,v);break;
 case 60:animA(p,(Anim*)(p+0x50),D_08106D40,v);break;
 case 31:animA(p,(Anim*)(p+0x54),D_08106D28,v);break;
 case 8:animA(p,(Anim*)(p+0x4C),D_08106D1C,v);break;
 case 9:animA(p,(Anim*)(p+0x4C),D_08106D34,v);break;
 case 6:animA(p,(Anim*)(p+0x38),D_08106CA4,v);animA(p,(Anim*)(p+0x3C),D_08106CB0,v);break;
 case 7:animA(p,(Anim*)(p+0x38),D_08106CBC,v);animA(p,(Anim*)(p+0x3C),D_08106CC8,v);break;
 case 0:case 62:case 63:timerA(p,D_08106C8C,v);animA(p,(Anim*)(p+0x30),D_08106C5C,v);animA(p,(Anim*)(p+0x34),D_08106C74,v);break;
 case 1:timerA(p,D_08106C94,v);animA(p,(Anim*)(p+0x30),D_08106C68,v);animA(p,(Anim*)(p+0x34),D_08106C80,v);break;
 case 36:case 37:case 38:case 39:case 64:case 65:timerA(p,D_08106C9C,v);break;
 }
}
