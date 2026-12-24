/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

typedef struct {u32 a,b,c,d;} Transfer;
typedef struct {Transfer *begin,*end,*unused,*cap;} Transfers;
typedef struct {u16 x,y,palette,tile,flags; u32 c; u8 a,b; u32 d; u8 enabled;} SpriteParams;
typedef struct {void *data; u16 size,pad;} DataSpan;
typedef struct {DataSpan image,tiles,palette,extra;} FrameData;
typedef struct {void **resource; u16 *sequence; u32 a; u16 frame,b; u32 c;} Anim;
typedef struct {void *owner; u32 id;} Handle;
void TilePaletteManager_TilePool_Construct(void *); void TilePaletteManager_TilePool_ReleaseHandle(void *,u32); u32 TilePaletteManager_TilePool_AllocHandle(void *,i32); void TilePaletteManager_Unresolved_080079F0(void *,i32);
i32 TilePaletteManager_TilePool_ResolveHandle(void *,u32); i32 TilePaletteManager_PalettePool_HandleToIndex(void *,u32); void TilePaletteManager_PalettePool_ReleaseHandle(void *,u32); void TilePaletteManager_PalettePool_Release(void *,i32);
void *func_080005D4(u32); void func_08000608(void *);
Anim *func_0805E568(void *,void *,i32,i32); void func_0805E5A4(Anim *,u16);
Transfers *SceneContext_GetTransferQueue(void *); void *SceneContext_GetResourceQueue(void *);
void DmaTransfer_BuildCopyDescriptor(Transfer *,void *,u32,u16);
void func_0805E6E0(void *,void *,u16,SpriteParams *);
void *func_080CFA7C(u32); void func_080CFAE4(void *); void *func_080D3378(u32);
void func_080D314C(void *,const void *,u32);
extern u8 D_08107874[];
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define PTR(o,n) (*(void **)((u8 *)(o)+(n)))
#define ANI(o,n) (*(Anim **)((u8 *)(o)+(n)))
#define SPR(o,n) (*(SpriteParams **)((u8 *)(o)+(n)))
static inline u8 *Fi(u8 *o,i32 i,u32 k,u32 off){u8 *b=(u8 *)(i*k+(u32)o);return b+=off;}
static inline void MakeElem(Transfer *t,void *src,u32 dst,u32 n){DmaTransfer_BuildCopyDescriptor(t,src,dst,n);}
#define FRAMEX(p) {Anim *p_=(p);void **res=p_->resource;void **vt=*(void ***)res;u32 k=p_->frame*4;u8 *f_=(u8 *)p_->sequence;((FrameData (*)(void **,u16))vt[4])(res,*(u16 *)(f_+k));}
#define FRAME(dst,p) {Anim *p_=(p);void **res=p_->resource;void **vt=*(void ***)res;u32 k=p_->frame*4;u8 *f_=(u8 *)p_->sequence;dst=((FrameData (*)(void **,u16))vt[4])(res,*(u16 *)(f_+k));}
static inline void frameV(Anim *p) {void **res=p->resource;void **vt=*(void ***)res;u32 k=p->frame*4;u8 *f=(u8 *)p->sequence;((FrameData (*)(void **,u16))vt[4])(res,*(u16 *)(f+k));}
static inline FrameData frameOf(Anim *p) {
 void **res=p->resource;void **vt=*(void ***)res;u32 k=p->frame*4;u8 *f=(u8 *)p->sequence;
 return ((FrameData (*)(void **,u16))vt[4])(res,*(u16 *)(f+k));
}
static inline void *allocCS(u32 bytes){void *p;p=func_080CFA7C(bytes);if(!p)p=func_080D3378(bytes);return p;}
static inline u32 *maxCS(u32 *a,u32 *b){if(*a<*b)return b;return a;}
static inline Transfer *UCopy(Transfer *first,Transfer *last,Transfer *result){for(;first!=last;first++,result++){if(result!=0)*result=*first;}return result;}
static inline Transfer *UFillN(u32 n,Transfer *first,const Transfer *x){for(;n!=0;n--,first++){if(first!=0)*first=*x;}return first;}
static inline void DestroyCS(Transfer *first,Transfer *last){for(;first!=last;first++){}}
static inline void DeallocateCS(Transfer *p){if(p!=0)func_080CFAE4(p);}
static inline Transfer *AllocElemsCS(u32 n){return n!=0?(Transfer*)allocCS(n*16):0;}
static inline void FillInsertCS(Transfers *v,Transfer *pos,u32 n,const Transfer *x){
 u32 old_size=v->end-v->begin;
 u32 len=old_size+*maxCS(&old_size,&n);
 Transfer *new_start=AllocElemsCS(len);
 Transfer *new_finish;
 new_finish=new_start;
 new_finish=UCopy(((volatile Transfers *)v)->begin,pos,new_finish);
 if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}
 else new_finish=UFillN(n,new_finish,x);
 {Transfer *l=v->end;DestroyCS(v->begin,l);}
 DeallocateCS(v->begin);
 {u32 ec=len*16;ec+=(u32)new_start;v->begin=new_start;v->end=new_finish;v->cap=(Transfer*)ec;}
}
static inline void pushTransfer(Transfers *v,Transfer *val0){Transfer *val;val=val0;
 if(v->end!=v->cap){if(v->end!=0){lblV:*v->end=*val;}v->end++;}
 else FillInsertCS(v,v->end,1,val);
}
static inline void FillInsertC2(Transfers *v,Transfer *pos,u32 n,const Transfer *x){
 u32 old_size=v->end-v->begin;
 u32 len=old_size+*maxCS(&old_size,&n);
 Transfer *new_start=AllocElemsCS(len);
 Transfer *new_finish;
 new_finish=new_start;
 new_finish=UCopy(((volatile Transfers *)v)->begin,pos,new_finish);
 if(n==1){if(new_finish!=0)*new_finish=*x;new_finish++;}
 else new_finish=UFillN(n,new_finish,x);
 {Transfer *l=v->end;DestroyCS(v->begin,l);}
 DeallocateCS(v->begin);
 {u32 ec=len*16;do{ec+=(u32)new_start;v->begin=new_start;}while(0);v->end=new_finish;v->cap=(Transfer*)ec;}
}
static inline void pushTransfe2(Transfers *v,Transfer *val0){Transfer *val;val=val0;
 if(v->end!=v->cap){if(v->end!=0){lblW:*v->end=*val;}v->end++;}
 else FillInsertC2(v,v->end,1,val);
}
static inline void Own(u8 *o,u32 off,void *p){if(p!=PTR(o,off))func_08000608(PTR(o,off));PTR(o,off)=p;}
#define DATA ((FrameData *)dmark)
void func_080BBCBC(u8 *o,Handle *h){
 struct {Handle a,b;} hs;u32 coords[8][2];u8 dmark[0];
 u32 i;SpriteParams **slot;u8 *pos;u32 off;
 TilePaletteManager_TilePool_Construct(&hs.a);hs.a.id=0;{Handle *b=&hs.b;TilePaletteManager_TilePool_Construct(b);b->id=0;
 TilePaletteManager_TilePool_ReleaseHandle(&hs.a,hs.a.id);hs.a.id=TilePaletteManager_TilePool_AllocHandle(&hs.a,2);
 TilePaletteManager_TilePool_ReleaseHandle(&hs.b,hs.b.id);hs.b.id=TilePaletteManager_TilePool_AllocHandle(&hs.b,3);b=(Handle *)((u8 *)b+HZ(h));}
 func_080D314C(coords,D_08107874,64);
 {Anim *a=func_0805E568(func_080005D4(20),PTR(o,0x77C),0,256);Anim **s=(Anim **)(o+0xAA4);if(a!=*s)func_08000608(*s);*s=a;}
 {Anim *a=func_0805E568(func_080005D4(20),PTR(o,0x77C),0,256);Anim **s=(Anim **)(o+0xAC8);if(a!=*s)func_08000608(*s);*s=a;}
 func_0805E5A4(ANI(o,0xAA4),0x91A);func_0805E5A4(ANI(o,0xAC8),0x91B);
 {u8 *f=o+0xAA8;frameV(ANI(o,0xAA4));func_080D314C(DATA,DATA,32);*(FrameData *)f=*DATA;}
 {Transfers *v0=SceneContext_GetTransferQueue(o);u8 *t_=o+0xAB0;void *s_=*(void **)t_;i32 p_=TilePaletteManager_TilePool_ResolveHandle(&hs.a,hs.a.id);void *d2=*(void **)t_;u32 n_=0;if(d2)n_=*(u16 *)(t_+4);MakeElem((Transfer *)DATA,s_,(MEM_VRAM + 0x10000)+p_*32,n_);pushTransfer(v0,(Transfer *)DATA);}
 {Transfers *v0=SceneContext_GetTransferQueue(o);u8 *t_=o+0xAB8;void *s_=*(void **)t_;i32 p_=TilePaletteManager_PalettePool_HandleToIndex(h,h->id);void *d2=*(void **)t_;u32 n_=0;if(d2)n_=*(u16 *)(t_+4);{Transfers *vv=v0;MakeElem((Transfer *)DATA,s_,(MEM_PALETTE + 0x200)+p_*32,n_);pushTransfer(vv,(Transfer *)DATA);}}
 {u8 *f=o+0xACC;{FrameData *z_;frameOf(ANI(o,0xAC8));}func_080D314C(DATA,DATA,32);*(FrameData *)f=*DATA;}
 {Transfers *v0=SceneContext_GetTransferQueue(o);u8 *t_=o+0xAD4;void *s_=*(void **)t_;i32 p_=TilePaletteManager_TilePool_ResolveHandle(&hs.b,hs.b.id);void *d2=*(void **)t_;u32 n_=0;if(d2)n_=*(u16 *)(t_+4);{Transfers *vv=v0;MakeElem((Transfer *)DATA,s_,(MEM_VRAM + 0x10000)+p_*32,n_);pushTransfe2(vv,(Transfer *)DATA);}}
 i=0;slot=(SpriteParams **)(o+0xAEC);pos=o-374;off=0;
 for(;i<=9;i++){
  SpriteParams *s=func_080005D4(28);
  s->x=0;s->y=0;s->palette=0;s->tile=0;s->flags=0;s->c=0;s->a=0;s->b=0;s->d=0;s->enabled=0;
  if(s!=*slot)func_08000608(*slot);*slot=s;
  if(i<=7){
   s->x=coords[i][0];s->y=coords[i][1];
   s->tile=TilePaletteManager_TilePool_ResolveHandle(&hs.b,hs.b.id);
   {SpriteParams *t=*slot;t->palette=TilePaletteManager_PalettePool_HandleToIndex(h,h->id);}
   (*slot)->flags=2;
   {void *q_=SceneContext_GetResourceQueue(o);u8 *t_=o+0xACC;void *d_=*(void **)t_;u32 n_=0;u8 *b=(u8 *)(off+(u32)o);if(d_)n_=*(u16 *)(t_+4);func_0805E6E0(q_,d_,n_,*(SpriteParams **)(b+0xAEC));}
  }else{
   s->x=*(u16 *)pos>>8;s->y=*(u16 *)(pos+2)>>8;
   s->tile=TilePaletteManager_TilePool_ResolveHandle(&hs.a,hs.a.id);
   {SpriteParams *t=*slot;t->palette=TilePaletteManager_PalettePool_HandleToIndex(h,h->id);}
   (*slot)->x=*(u16 *)pos>>8;(*slot)->y=*(u16 *)(pos+2)>>8;(*slot)->flags=pos[11];
   {void *q_=SceneContext_GetResourceQueue(o);u8 *t_=o+0xAA8;void *d_=*(void **)t_;u32 n_=0;u8 *b=(u8 *)(off+(u32)o);if(d_)n_=*(u16 *)(t_+4);func_0805E6E0(q_,d_,n_,*(SpriteParams **)(b+0xAEC));}
  }
  (*slot++)->enabled=1;pos+=64;off+=4;
 }
 TilePaletteManager_TilePool_ReleaseHandle(&hs.b,hs.b.id);TilePaletteManager_Unresolved_080079F0(&hs.b,2);
 TilePaletteManager_TilePool_ReleaseHandle(&hs.a,hs.a.id);TilePaletteManager_Unresolved_080079F0(&hs.a,2);
 TilePaletteManager_PalettePool_ReleaseHandle(h,h->id);TilePaletteManager_PalettePool_Release(h,2);
}
