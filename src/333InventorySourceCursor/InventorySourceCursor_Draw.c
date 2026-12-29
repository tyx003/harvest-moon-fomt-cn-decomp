/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct {u32 a,b,c,d;} Rec;
typedef struct {Rec *begin,*end,*unused,*cap;} Vec;
typedef struct {void *p;u16 n,pad;} Res;
typedef struct {Res r[4];} Frame;
typedef struct {u16 x,y,a,b,c;u32 d;u8 e,f;u32 g;u8 h;} Draw;
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32); i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);
Vec *SceneContext_GetTransferQueue(void*); void *SceneContext_GetResourceQueue(void*);
void DmaTransfer_BuildCopyDescriptor(Rec*,void*,i32,u16);
void func_0805E634(void*); void func_0805E6E0(void*,void*,u16,Draw*);
void *func_080CFA7C(i32); void func_080CFAE4(void*); void *func_080D3378(i32);
static inline Rec *MakeUpload(Rec *e,void *s,i32 d,i32 z){DmaTransfer_BuildCopyDescriptor(e,s,d,z);return e;}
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
#define W(p,o) (*(i32*)((u8*)(p)+(o)))
#define P(p,o) (*(void**)((u8*)(p)+(o)))
#define H(p,o) (*(u16*)((u8*)(p)+(o)))
static inline void PushC(Rec *r,Vec *v0,void *p,u32 val,u32 n,i32 base){Vec*v=v0;PushBack(v,MakeUpload(r,p,(val<<5)+base,n));}
static inline void Push(Rec *r,Vec *v,void *p,u32 val,u32 n,i32 base){PushBack(v,MakeUpload(r,p,(val<<5)+base,n));}
Frame sub_080D3964(void*,u32,void*);
static inline Frame GetFrame(u8 *o,void *a){void *res=P(o,0x38);void *vt=P(res,0);u32 idx=H(a,0xc)*4;return ((Frame (*)(void*,u32))P(vt,0x10))(res,H(P(o,0x3c),idx));}
void func_080CE4F8(u8 *o){
Frame frame; Draw d; Rec r;void *a,*a2,*b,*root;u32 z,one;
if(o[0x84]){void *owner; i32 compare; i32 *field; owner=P(P(o,0),0x94);if(owner){field=(i32*)(o+0x80);compare=W(owner,0xbc);if(*field!=compare&&W(o,0x7c)>9)o[0x68]=0;else o[0x68]=1;}}
if(!o[0x68])return;
if(W(P(o,0),0x88)==3)func_0805E634(o+0x38);
{void*a0=o+0x38;
frame=GetFrame(o,a0);}{
d.x=0;d.y=0;d.a=0;d.b=0;d.c=0;d.d=0;d.e=0;d.f=0;d.g=0;d.h=0;
if(!ResSize(&frame.r[0]))return;
d=*(Draw*)(o+0x4c);d.x=H(o,0x34);d.y=H(o,0x36);d.c=one=1;
a=o+0x74;d.a=TilePaletteManager_PalettePool_HandleToIndex(a,W(a,4));b=o+0x6c;d.b=TilePaletteManager_TilePool_ResolveHandle(b,W(b,4));d.h=1;
root=SceneContext_GetResourceQueue(P(o,0));{void*q=frame.r[0].p;Res*fr=&frame.r[0];u32 m=0;a2=a;if(q)m=fr->n;func_0805E6E0(root,q,m,&d);}}
{Vec*v=SceneContext_GetTransferQueue(P(o,0));Res*f1=&frame.r[1];void*p1=f1->p;u32 val;do{val=TilePaletteManager_TilePool_ResolveHandle(b,W(b,4));}while(0);PushC(&r,v,p1,val,ResSize(f1),(MEM_VRAM + 0x10000));}
{Vec*v=SceneContext_GetTransferQueue(P(o,0));Res*f2=&frame.r[2];void*p2=f2->p;u32 val=TilePaletteManager_PalettePool_HandleToIndex(a2,W(a2,4));PushC(&r,v,p2,val,ResSize(f2),(MEM_PALETTE + 0x200));}
}
