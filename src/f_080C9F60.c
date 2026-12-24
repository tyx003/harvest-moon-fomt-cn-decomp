/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct {i32 a,b,c,d;} Elem;
typedef struct {Elem *begin,*end;i32 pad;Elem *cap;} Vec;
typedef struct {i32 f0,f4;u8 f8;i32 fC,f10,f14,f18;} Obj;
extern void *func_080CFA7C(i32); extern void func_080CFAE4(void*); extern void *func_080D3378(i32);
extern Vec *SceneContext_GetTransferQueue(i32); extern void DmaTransfer_BuildCopyDescriptor(Elem*,i32,i32,i32);
static inline const u32 *Max(const u32*a,const u32*b){if(*a<*b)return b;return a;}
static inline void *Allocate(u32 n){void*p=func_080CFA7C(n);if(!p)p=func_080D3378(n);return p;}
static inline Elem *AllocElems(u32 n){return n?(Elem*)Allocate(n*16):0;}
static inline Elem *UCopy(Elem*f,Elem*l,Elem*r){for(;f!=l;f++,r++){if(r)*r=*f;}return r;}
static inline Elem *UFillN(u32 n,Elem*f,const Elem*x){for(;n;n--,f++){if(f)*f=*x;}return f;}
static inline void Destroy(Elem*f,Elem*l){for(;f!=l;f++){}}
static inline void Deallocate(Elem*p){if(p)func_080CFAE4(p);}
static inline void FillInsert(Vec*v,Elem*pos,u32 n,const Elem*x){u32 old_size=v->end-v->begin;u32 len=old_size+*Max(&old_size,&n);Elem*new_start=AllocElems(len);Elem*new_finish;new_finish=new_start;new_finish=UCopy(v->begin,pos,new_finish);if(n==1){if(new_finish)*new_finish=*x;new_finish++;}else new_finish=UFillN(n,new_finish,x);{Elem*l=v->end;Destroy(v->begin,l);}Deallocate(v->begin);{Elem*ec=(Elem*)(len*16+(u32)new_start);v->begin=new_start;v->end=new_finish;v->cap=ec;}}
static inline void PushBack(Vec*v,const Elem*x){if(v->end!=v->cap){if(v->end)*v->end=*x;v->end++;}else FillInsert(v,v->end,1,x);}
static inline void Load(Elem*e,i32 src){DmaTransfer_BuildCopyDescriptor(e,src,(MEM_VRAM + 0x480),0x1C0);}
Obj *func_080C9F60(Obj*arg0,i32 arg1){Elem e;Vec*v;i32 src;arg0->f0=0;arg0->f4=99;arg0->f8=0;arg0->fC=0;arg0->f10=0;arg0->f14=1;arg0->f18=arg1;v=SceneContext_GetTransferQueue(arg1);src=0x084D6C38;Load(&e,src);PushBack(v,&e);return arg0;}
