/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct {u32 a,b,c,d;} Rec;
typedef struct {Rec *begin,*end,*unused,*cap;} Vec;
typedef struct {void *p;u16 n,pad;} Res;
Vec *SceneContext_GetTransferQueue(void*); void *SceneContext_GetResourceQueue(void*);
void DmaTransfer_BuildCopyDescriptor(Rec*,void*,i32,u32);
void func_0805E6E0(void*,void*,u32,void*);
void *func_080CFA7C(i32); void func_080CFAE4(void*); void *func_080D3378(i32);
static inline Rec *MakeUpload(Rec *e,void *s,i32 d,i32 z){DmaTransfer_BuildCopyDescriptor(e,s,d,z);return e;}
static inline void *ResData(Res *r){return r->p;}
static inline u32 ResSize(Res *r){return r->p?r->n:0;}
static inline const u32 *Max(const u32 *a,const u32 *b){if(*a<*b)return b;return a;}
static inline void *Allocate(u32 bytes){void *p=func_080CFA7C(bytes);if(p==0)p=func_080D3378(bytes);return p;}
static inline Rec *AllocElems(u32 n){return n!=0?(Rec*)Allocate(n*16):0;}
static inline Rec *UCopy(Rec *first,Rec *last,Rec *result){for(;first!=last;first++,result++){if(result!=0)*result=*first;}return result;}
static inline Rec *UFillN(u32 n,Rec *first,const Rec *x){for(;n!=0;n--,first++){if(first!=0)*first=*x;}return first;}
static inline void Destroy(Rec *first,Rec *last){for(;first!=last;first++){}}
static inline void Deallocate(Rec *p){if(p!=0)func_080CFAE4(p);}
static inline void FillInsert(Vec *v,Rec *pos,u32 n,const Rec *x){u32 old_size=v->end-v->begin;u32 len=old_size+*Max(&old_size,&n);Rec *new_start=AllocElems(len);Rec *new_finish;new_finish=new_start;new_finish=UCopy(((volatile Vec*)v)->begin,pos,new_finish);if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}else new_finish=UFillN(n,new_finish,x);{Rec *l=v->end;Destroy(v->begin,l);}Deallocate(v->begin);{Rec *ec=new_start+len;v->begin=new_start;v->end=new_finish;v->cap=ec;}}
static inline void PushBack(Vec *v,const Rec *x){if(v->end!=v->cap){if(v->end!=0)*v->end=*x;v->end++;}else FillInsert(v,v->end,1,x);}
static inline void PushC(Rec *r,Vec *v0,void *p,u32 val,u32 n,i32 base){Vec*v=v0;PushBack(v,MakeUpload(r,p,(val<<5)+base,n));}
static inline void PushD(Rec *r,Vec *v0,void *p,u32 n,i32 dest){Vec*v=v0;PushBack(v,MakeUpload(r,p,dest,n));}
static inline void FillInsertK(Vec *v,Rec *pos,u32 n,const Rec *x){u32 old_size=v->end-v->begin;u32 len=old_size+*Max(&old_size,&n);Rec *new_start=AllocElems(len);Rec *new_finish;new_finish=new_start;new_finish=UCopy(((volatile Vec*)v)->begin,pos,new_finish);if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}else new_finish=UFillN(n,new_finish,x);{Rec *l=v->end;Destroy(v->begin,l);}Deallocate(v->begin);{Rec *ec=(Rec*)(len*16+(u32)new_start);v->begin=new_start;v->end=new_finish;v->cap=ec;}}
static inline void PushBackK(Vec *v,const Rec *x){if(v->end!=v->cap){if(v->end!=0)*v->end=*x;v->end++;}else FillInsertK(v,v->end,1,x);}
static inline void PushDK(Rec *r,Vec *v0,void *p,u32 n,i32 dest){Vec*v=v0;PushBackK(v,MakeUpload(r,p,dest,n));}
#define P(p,o) (*(void**)((u8*)(p)+(o)))
#define TILE(s) (*(u16*)((u8*)(s)+6))
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
void func_080BA218(u8 *p,i32 start){
 Rec r; i32 pdi0; i32 pdi1; i32 pdi2; i32 pdi3; i32 pdi4; i32 pdi5; i32 pdi6; i32 pdi7; i32 pdi8; i32 pdi9; i32 pdi10; i32 pdk0; i32 pdk1; i32 pdk2; i32 pdk3; i32 pdk4; i32 pdk5; i32 pdk6; i32 pdk7; i32 pdk8; i32 pdk9; i32 pdk10; i32 pdk11; i32 pdk12; u32 i; i32 pdx0; i32 pdx1; u32 k,off; i32 pos; u32 lastTile,startBytes;
 {u32 j; j=0; do { i32 q1=j*15+start; TILE(((void**)(p+0x7c8))[j+HZ(j)])=q1; j++; } while(j<=4);}
 {u32 j; j=0; lastTile=start+105;  do { i32 q2=j*15+start+75; TILE(((void**)(p+0x884))[j+HZ(q2)])=q2; j++; } while(j<=1);}
 TILE(P(p,0x8d0))=lastTile;
 i=0; do {
  {Vec *v=SceneContext_GetTransferQueue(p); void *d; u32 val; u32 ci; u32 o=i*32; u8 *b; b=(u8*)(o+(u32)p); ci=0x7e4; d=ResData((Res*)(b+ci)); b=0; val=i*15+start; PushC(&r,v,d,val,ResSize((Res*)(p+i*32+ci)),(MEM_VRAM + 0x10000)); ci=0;}
  {void *q=SceneContext_GetResourceQueue(p); void *d=ResData((Res*)(p+i*32+0x7dc)); func_0805E6E0(q,d,ResSize((Res*)(p+i*32+0x7dc)),((void**)(p+0x7c8))[i]);}
  i++;
 } while(i<=4);
 k=0; do {
  {Vec *v=SceneContext_GetTransferQueue(p); void *d; d=ResData((Res*)(p+k*32+0x894)); {u32 n=ResSize((Res*)(p+k*32+0x894)); u32 dv=k*15+start; dv=(dv<<5)+(MEM_VRAM + 0x10960); PushDK(&r,v,d,n,dv);}}
  {void *q=SceneContext_GetResourceQueue(p); void *d=ResData((Res*)(p+k*32+0x88c)); func_0805E6E0(q,d,ResSize((Res*)(p+k*32+0x88c)),((void**)(p+0x884))[k]);}
  k++;
 } while(k<=1);
 PushC(&r,SceneContext_GetTransferQueue(p),ResData((Res*)(p+0x8dc)),start,ResSize((Res*)(p+0x8dc)),(MEM_VRAM + 0x10D20));
 {void *q=SceneContext_GetResourceQueue(p); void *d=ResData((Res*)(p+0x8d4)); func_0805E6E0(q,d,ResSize((Res*)(p+0x8d4)),P(p,0x8d0));}
 lastTile=100; lastTile=101; lastTile=102; lastTile=103; lastTile=104; lastTile=105; lastTile=106; lastTile=107;
    }
