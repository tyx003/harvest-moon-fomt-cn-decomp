/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct CmdAD {u32 a,b,c,d;} CmdAD;
typedef struct VecAD {CmdAD *begin,*end,*unused,*cap;} VecAD;
VecAD *SceneContext_GetTransferQueue(void *);
void *SceneContext_GetDisplayRegs(void *);
void DmaTransfer_BuildCopyDescriptor(CmdAD *,void *,u32,i32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline CmdAD *AllocElems(u32 n) { return n != 0 ? (CmdAD *)Allocate(n * sizeof(CmdAD)) : 0; }
static inline CmdAD *UCopy(CmdAD *first, CmdAD *last, CmdAD *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline CmdAD *UFillN(u32 n, CmdAD *first, const CmdAD *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(CmdAD *first, CmdAD *last) { for (; first != last; first++) { } }
static inline void Deallocate(CmdAD *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(VecAD *v, CmdAD *pos, u32 n, const CmdAD *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); CmdAD *new_start = AllocElems(len); CmdAD *new_finish; new_finish = new_start; new_finish = UCopy(((volatile VecAD*)v)->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { CmdAD *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { u32 ec = len * 16; ec += (u32)new_start; v->begin = new_start; v->end = new_finish; v->cap = (CmdAD*)ec; } }
static inline void PushBack(VecAD *v, const CmdAD *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }
static inline void F20(CmdAD *c,u8 *s,i32 a){DmaTransfer_BuildCopyDescriptor(c,s,a,4);}
static inline void CopyU16(u16 *d, const u16 *s) { *d = *s; }
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
void func_0805AA5C(u8 *o){
 u32 L[5]; u16 h; i32 i; VecAD *v; i32 x;
 { u8 *r=(u8*)SceneContext_GetDisplayRegs(o); *(u16*)L=*(u16*)(o+0x10ca); CopyU16((u16*)(r+20),(u16*)L); }
 { u8 *r=(u8*)SceneContext_GetDisplayRegs(o); *(u16*)L=*(u16*)(o+0x10cc); CopyU16((u16*)(r+24),(u16*)L); }
 { u8 *r=(u8*)SceneContext_GetDisplayRegs(o); *(u16*)L=*(u16*)(o+0x10ce); CopyU16((u16*)(r+28),(u16*)L); }
{u16 *q=(u16*)(o+0x10d4);h=*(u16*)(o+0x10ce)&0xFFF0;if(*q!=h){i32 t,xx,y;
*q=h;--*(i16*)(o+0x10da);if(*(i16*)(o+0x10da)<0)*(i16*)(o+0x10da)=2;
t=(*q-16)&0x1F0;x=t>>3;{CmdAD*lp;i=0;y=(t>>8)<<11;lp=(CmdAD*)(L+1);xx=(x&31)*2;
for(;i<=19;i++){{VecAD *tv=SceneContext_GetTransferQueue(o); i32 k=*(i16*)(o+0x10da); i32 m=i*3+k; u8 *s; v=tv; s=(u8*)(m*4+(u32)o); s+=0x8ca; F20((CmdAD*)(L+1),s,xx+(y+(i<<6))+(MEM_VRAM + 0xC800));PushBack(v,lp);}}}
}}
{u16 *q=(u16*)(o+0x10d2);h=*(u16*)(o+0x10cc)&0xFFF0;if(*q!=h){i32 t,y;
*q=h;--*(i16*)(o+0x10d8);if(*(i16*)(o+0x10d8)<0)*(i16*)(o+0x10d8)=2;
t=(*q-16)&0x1F0;x=t>>3;
if((u16)(*(u16*)(o+0x10d2)-0x90)<=0x2F){
{i32 xx;i32 m;i32 T;i=3;for(;i<=17;i++){VecAD *tv=(m=31,T=x&m,xx=T*2,SceneContext_GetTransferQueue(o)); i32 k=*(i16*)(o+0x10d8); i32 m=i*3+k+HZ(k); u8 *s; v=tv; s=(u8*)(m*4+(u32)o); s+=0xbca; F20((CmdAD*)L,s,xx+(((t>>8)<<11)+(i<<6))+(MEM_VRAM + 0xD800));{CmdAD *lp=(CmdAD*)((u32)L+HZ(T));if (v->end != v->cap) { if (v->end != 0) { *v->end = *(CmdAD*)L; } v->end++; } else { FillInsert(v, v->end, 1, lp); }}}}
}else{{i32 xx;i32 m;i32 T;i=3;for(;i<=17;i++){VecAD *tv=(m=31,T=x&m,xx=T*2,SceneContext_GetTransferQueue(o)); i32 k=*(i16*)(o+0x10d8); i32 m=i*3+k+HZ(k); u8 *s; v=tv; s=(u8*)(m*4+(u32)o); s+=0x9ca; F20((CmdAD*)L,s,xx+(((t>>8)<<11)+(i<<6))+(MEM_VRAM + 0xD800));{CmdAD *lp=(CmdAD*)((u32)L+HZ(T));if (v->end != v->cap) { if (v->end != 0) { *v->end = *(CmdAD*)L; } v->end++; } else { FillInsert(v, v->end, 1, lp); }}}}}}}
{u16 *q=(u16*)(o+0x10d0);h=*(u16*)(o+0x10ca)&0xFFF0;if(*q!=h){i32 t,x,y;
*q=h;--*(i16*)(o+0x10d6);if(*(i16*)(o+0x10d6)<0)*(i16*)(o+0x10d6)=2;
t=(*q-16)&0x1F0;x=t>>3;{CmdAD*lp;i=17;y=(t>>8)<<11;lp=(CmdAD*)L;x&=31;x<<=1;for(;i<=19;i++){VecAD *tv=SceneContext_GetTransferQueue(o); i32 k=*(i16*)(o+0x10d6); i32 m=i*3+k; u8 *s; v=tv; s=(u8*)(m*4+(u32)o); s+=0xaca; F20((CmdAD*)L,s,x+(y+(i<<6))+(MEM_VRAM + 0xE800));if (v->end != v->cap) { if (v->end != 0) { *v->end = *(CmdAD*)L; } v->end++; } else { FillInsert(v, v->end, 1, lp); }}}
}
}
}
