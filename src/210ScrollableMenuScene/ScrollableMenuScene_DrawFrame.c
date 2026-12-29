/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct {u32 a,b,c,d;} Rec;
typedef struct {Rec *begin,*end,*unused,*cap;} Vec;
typedef struct {void *p;u16 n,pad;} Res;
typedef struct {Res r[4];} Frame;
typedef struct {u16 x,y,a,b,c;u32 d;u8 e,f;u32 g;u8 h;} Draw;
Vec *SceneContext_GetTransferQueue(void*); void *SceneContext_GetResourceQueue(void*);
void DmaTransfer_BuildCopyDescriptor(Rec*,void*,i32,u16);
void func_0805E634(void*); void func_0805E6E0(void*,void*,u16,Draw*);
void *func_080CFA7C(i32); void func_080CFAE4(void*); void *func_080D3378(i32);
static inline Rec *MakeUpload(Rec *e,void *s,i32 d,i32 z){DmaTransfer_BuildCopyDescriptor(e,s,d,z);return e;}
static inline void *ResPtr(Res *r){return r->p;}
static inline u32 ResSize(Res *r){return r->p?r->n:0;}
static inline const u32 *Max(const u32 *a,const u32 *b){if(*a<*b)return b;return a;}
static inline void *Allocate(u32 bytes){void *p=func_080CFA7C(bytes);if(p==0)p=func_080D3378(bytes);return p;}
static inline Rec *AllocElems(u32 n){return n!=0?(Rec*)Allocate(n*16):0;}
static inline Rec *UCopy(Rec *first,Rec *last,Rec *result){for(;first!=last;first++,result++){if(result!=0)*result=*first;}return result;}
static inline Rec *UFillN(u32 n,Rec *first,const Rec *x){for(;n!=0;n--,first++){if(first!=0)*first=*x;}return first;}
static inline void Destroy(Rec *first,Rec *last){for(;first!=last;first++){}}
static inline void Deallocate(Rec *p){if(p!=0)func_080CFAE4(p);}
static inline void FillInsert(Vec *v,Rec *pos,u32 n,const Rec *x){u32 old_size=v->end-v->begin;u32 len=old_size+*Max(&old_size,&n);Rec *new_start=AllocElems(len);Rec *new_finish;new_finish=new_start;new_finish=UCopy(((volatile Vec*)v)->begin,pos,new_finish);if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}else new_finish=UFillN(n,new_finish,x);{Rec *l=v->end;Destroy(v->begin,l);}Deallocate(v->begin);{Rec *ec=(Rec*)(len*16+(u32)new_start);v->begin=new_start;v->end=new_finish;v->cap=ec;}}
static inline void PushBack(Vec *v,const Rec *x){if(v->end!=v->cap){if(v->end!=0)*v->end=*x;v->end++;}else FillInsert(v,v->end,1,x);}
static inline void PushC(Rec *r,Vec *v0,void *p,u32 n,i32 dest){Vec *v=v0;PushBack(v,MakeUpload(r,p,dest,n));}
#define W(p,o) (*(i32*)((u8*)(p)+(o)))
#define P(p,o) (*(void**)((u8*)(p)+(o)))
#define H(p,o) (*(u16*)((u8*)(p)+(o)))
static inline Frame GetFrame(u8 *o,void *a,i32 k){void *res=P(o,k);void *vt=P(res,0);u32 idx=H(a,0xc);u8 *pp=o+k+4;idx*=4;return ((Frame (*)(void*,u32))P(vt,0x10))(res,H(*(u8**)pp,idx));}
void func_08075EEC(u8 *o){
 Draw d; Frame f0; Rec r; Frame f1; i32 z0;
 {u8 *b=P(o,8); i16 h=*(i16*)((u8*)P(b,4)+14); i32 lim=(i16)(h-160); {i32 c=*(i16*)(b+0x590)<lim; u8 *pa=o+0xa8; z0=0; *pa=c;}}
 {u8 *b2=P(o,8); i32 c=0; if(*(i16*)(b2+0x590)>0) c=1; o[0x70]=c;}
 d.x=z0;d.y=z0;d.a=z0;d.b=z0;d.c=z0;d.d=z0;d.e=0;d.f=0;d.g=z0;d.h=0;
 {void *a=o+0xe8; func_0805E634(a); f0=GetFrame(o,a,0xe8);}
 d=*(Draw*)(o+0xfc); d.x=H(o,0xe4); d.y=H(o,0xe6); d.a=0; d.b=0;
 {void *root=SceneContext_GetResourceQueue(o); func_0805E6E0(root,ResPtr(&f0.r[0]),ResSize(&f0.r[0]),&d);}
 {Vec *v=SceneContext_GetTransferQueue(o); PushC(&r,v,ResPtr(&f0.r[1]),ResSize(&f0.r[1]),(MEM_VRAM + 0x10000));}
 {void *a=o+0xb0; func_0805E634(a); f1=GetFrame(o,a,0xb0);}
 d=*(Draw*)(o+0xc4); d.x=H(o,0xac); d.y=H(o,0xae); d.a=0; d.b=1;
 {void *root=SceneContext_GetResourceQueue(o); func_0805E6E0(root,ResPtr(&f1.r[0]),ResSize(&f1.r[0]),&d);}
 {Vec *v=SceneContext_GetTransferQueue(o); PushC(&r,v,ResPtr(&f1.r[1]),ResSize(&f1.r[1]),(MEM_VRAM + 0x10020));}
 {void *a=o+0x40; func_0805E634(a);
 if(o[0x70]){ Frame f2; f2=GetFrame(o,a,0x40);
 d=*(Draw*)(o+0x54); d.x=H(o,0x3c); d.y=H(o,0x3e); d.a=0; d.b=2;
 {void *root=SceneContext_GetResourceQueue(o); func_0805E6E0(root,ResPtr(&f2.r[0]),ResSize(&f2.r[0]),&d);}
 {Vec *v=SceneContext_GetTransferQueue(o); PushC(&r,v,ResPtr(&f2.r[1]),ResSize(&f2.r[1]),(MEM_VRAM + 0x10040));}
 }}
 {void *a=o+0x78; func_0805E634(a);
 if(o[0xa8]){ Frame f3; f3=GetFrame(o,a,0x78);
 d=*(Draw*)(o+0x8c); d.x=H(o,0x74); d.y=H(o,0x76); d.a=0; d.b=3;
 {void *root=SceneContext_GetResourceQueue(o); func_0805E6E0(root,ResPtr(&f3.r[0]),ResSize(&f3.r[0]),&d);}
 {Vec *v=SceneContext_GetTransferQueue(o); PushC(&r,v,ResPtr(&f3.r[1]),ResSize(&f3.r[1]),(MEM_VRAM + 0x10060));}
 }}
 {void *ow=P(o,8); ((void (*)(void*))(*(void***)((u8*)ow+0x5B4))[3])(ow);}

     o=(void *)100; o=(void *)101; o=(void *)102; o=(void *)103; o=(void *)104; o=(void *)105;
    }
