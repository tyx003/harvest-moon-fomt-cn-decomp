/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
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
void *func_080005D4(u32);
void func_08000608(void *);
i32 TilePaletteManager_PalettePool_HandleToIndex(i32,u32);
Transfers *SceneContext_GetTransferQueue(void *);
void *SceneContext_GetResourceQueue(void *);
void DmaTransfer_BuildCopyDescriptor(Transfer *,void *,u32,u16);
Anim *func_0805E568(void *,void *,i32,i32);
void func_0805E5A4(Anim *,u16);
void func_0805E6E0(void *,void *,u16,SpriteParams *);
u16 func_080BB2C4(void *,i32,i32,i32);
void *func_080CFA7C(u32);
void func_080CFAE4(void *);
void *func_080D3378(u32);
void func_080D314C(void *,const void *,u32);
#define PTR(o,n) (*(void **)((u8 *)(o)+(n)))
#define ANI(o,n) (*(Anim **)((u8 *)(o)+(n)))
#define SPR(o,n) (*(SpriteParams **)((u8 *)(o)+(n)))
#define WORD(o,n) (*(u32 *)((u8 *)(o)+(n)))
static inline u8 *Fi(u8 *o,i32 i,u32 k,u32 off){u8 *b=(u8 *)(i*k+(u32)o);return b+=off;}
#define FIK(o,i,m,kv,K) ({u8 *b_=(u8 *)((i)*(m)+(u32)(o));kv=K;b_+=kv;b_;})
static inline void MakeElem(Transfer *t,void *src,u32 dst,u32 n){DmaTransfer_BuildCopyDescriptor(t,src,dst,n);}
#define UPTILESI(o,i,K,dst,this) {Transfers *v0=SceneContext_GetTransferQueue(o);u8 *t_=Fi(o,i,32,K);void *d0=*(void **)t_;void *a_;a_=d0;{u32 n_=0;if(a_)n_=*(u16 *)(t_+4);{Transfers *vv=v0;MakeElem((Transfer *)(this),a_,dst,n_);pushTransfer(vv,(Transfer *)(this));}}}
#define UPTILES(o,f,dst,this) {Transfers *v0=SceneContext_GetTransferQueue(o);u8 *t_=(f)+8;void *d_=*(void **)t_;{u32 n_=0;if(d_)n_=*(u16 *)(t_+4);{Transfers *vv=v0;MakeElem((Transfer *)(this),d_,dst,n_);pushTransfer(vv,(Transfer *)(this));}}}
#define UPPAL(o,i,k,pal) {Transfers *v_=SceneContext_GetTransferQueue(o);void *s_=*(void **)FIK(o,i,32,kp,k);i32 p_=Pal(pal);u8 *t2=Fi(o,i,32,kp);void *d2=*(void **)t2;u32 n_=0;if(d2)n_=*(u16 *)(t2+4);MakeElem((Transfer *)DATA,s_,(MEM_PALETTE + 0x200)+p_*32,n_);{Transfer *pv=(Transfer *)DATA;pushTransfer(v_,pv);}}
#define UPQ(o,i,k,spr) {void *q_=SceneContext_GetResourceQueue(o);u32 kq;void *d_=*(void **)FIK(o,i,32,kq,k);u8 *t2=Fi(o,i,32,kq);void *d2=*(void **)t2;u32 n_=0;if(d2)n_=*(u16 *)(t2+4);func_0805E6E0(q_,d_,n_,spr);}
#define ASSIGN(slot,value) {void *v_=(value);void **s_=(void **)(slot);if(v_!=*s_)func_08000608(*s_);*s_=v_;}
#define ASSIGNK(o,i,kv,K,value) {void *v_=(value);u8 *s_=(u8 *)((i)*4+(u32)(o));kv=K;s_+=kv;if(v_!=*(void **)s_)func_08000608(*(void **)s_);*(void **)s_=v_;}
static inline i32 Pal(u8 *p){return TilePaletteManager_PalettePool_HandleToIndex((i32)p,WORD(p,4));}
static inline void SetPal(SpriteParams *s,u16 p){s->palette=p;}
static inline void assignOwned(void **slot,void *value) {
 if(value!=*slot) func_08000608(*slot);
 *slot=value;
}
static inline SpriteParams *newParams(void) {
 SpriteParams *p;
 p=func_080005D4(28);
 {u8 z=0;p->x=0;p->y=0;p->palette=0;p->tile=0;p->flags=0;p->c=0;p->a=z;p->b=z;p->d=0;p->enabled=z;}
 return p;
}
static inline SpriteParams *newParamsH(void) {
 SpriteParams *p;
 p=func_080005D4(28);
 {u32 w=((u32)(u16)(u32)p)>>16;u8 z=0;p->x=w;p->y=w;p->palette=w;p->tile=w;p->flags=w;p->c=w;p->a=z;p->b=z;p->d=w;p->enabled=z;}
 return p;
}
#define NEWPW(set) ({SpriteParams *p_=func_080005D4(28);set;{u8 z=0;p_->x=zw;p_->y=zw;p_->palette=zw;p_->tile=zw;p_->flags=zw;p_->c=zw;p_->a=z;p_->b=z;p_->d=zw;p_->enabled=z;}p_;})
static inline FrameData frameOf(Anim *p) {
 void **res=p->resource;void **vt=*(void ***)res;u32 k=p->frame*4;u8 *f=(u8 *)p->sequence;
 return ((FrameData (*)(void **,u16))vt[4])(res,*(u16 *)(f+k));
}
static inline void frame(FrameData *out,Anim *p) {
 void **res=p->resource;void **vt=*(void ***)res;u32 k=p->frame*4;u8 *f=(u8 *)p->sequence;
 ((void (*)(FrameData *,void **,u16))vt[4])(out,res,*(u16 *)(f+k));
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
 if(v->end!=v->cap){if(v->end!=0)*v->end=*val;v->end++;}
 else FillInsertCS(v,v->end,1,val);
}
#define DATA ((FrameData *)dmark)
void func_080BA6D0(u8 *o,i32 base) {
 i32 coords[16];
 u8 dmark[0];
 i32 i,tile;
 FrameData *d2,*d3;
 i32 *coordY;
 Anim *a;
 Transfers *v;
 void *queue;
 u32 k,k2,kb,kp,kq;
 u32 zw;
 u32 en;
 func_080D314C(coords,(void *)0x08107804,64);
 i=0;
 coordY=coords+1;
 en=1;
 do {
 ASSIGN(Fi(o,i,4,0x7B4),func_0805E568(func_080005D4(20),PTR(o,0x77C),0,256));
 ASSIGNK(o,i,k,0x7C8,newParamsH());
 a=*(Anim **)Fi(o,i,4,0x7B4);
 func_0805E5A4(a,func_080BB2C4(o,0,i,0));
 (*(SpriteParams **)Fi(o,i,4,k))->tile=base+i*15;
 {SpriteParams *s=*(SpriteParams **)Fi(o,i,4,k);s->palette=Pal(FIK(o,i,8,k2,0x73C));}
 (*(SpriteParams **)Fi(o,i,4,k))->flags=1;
 (*(SpriteParams **)Fi(o,i,4,k))->enabled=en;
 (*(SpriteParams **)Fi(o,i,4,k))->x=coords[i*2];
 {u32 t8=i*8;(*(SpriteParams **)Fi(o,i,4,k))->y=*(i32 *)((u8 *)coordY+t8);}
 i++;
 }while(i<=4);
 for(i=0;i<=1;i++){
 ASSIGN(Fi(o,i,4,0x87C),func_0805E568(func_080005D4(20),PTR(o,0x77C),0,256));
 ASSIGNK(o,i,k,0x884,NEWPW(zw=0));
 a=*(Anim **)Fi(o,i,4,0x87C);
 kb=0xB40;
 {u32 t4=i*4;func_0805E5A4(a,func_080BB2C4(o,1,i,WORD(o+kb,t4)));}
 (*(SpriteParams **)Fi(o,i,4,k))->tile=base+75+i*15;
 {SpriteParams *s=*(SpriteParams **)Fi(o,i,4,k);s->palette=Pal(FIK(o,i,8,k2,0x764));}
 (*(SpriteParams **)Fi(o,i,4,k))->flags=1;
 (*(SpriteParams **)Fi(o,i,4,k))->enabled=1;
 (*(SpriteParams **)Fi(o,i,4,k))->x=coords[i*2+10];
 {i32 j=i*2+10;(*(SpriteParams **)Fi(o,i,4,k))->y=coordY[j];}
 }
 assignOwned((void **)(o+0x8CC),func_0805E568(func_080005D4(20),PTR(o,0x77C),0,256));
 assignOwned((void **)(o+0x8D0),NEWPW((void)0));
 {Anim *a2=ANI(o,0x8CC);
 func_0805E5A4(a2,func_080BB2C4(o,2,0,WORD(o,0xB50)));}
 SPR(o,0x8D0)->tile=base+105;
 {SpriteParams *s=SPR(o,0x8D0);s->palette=Pal(o+0x774);}
 SPR(o,0x8D0)->flags=1;SPR(o,0x8D0)->enabled=1;
 SPR(o,0x8D0)->x=coords[14];SPR(o,0x8D0)->y=coords[15];
 for(i=0,d2=DATA;i<=4;i++){
 u8 *f;
 f=o+0x7DC+i*32;
 {FrameData *z_;frameOf(ANI(o,0x7B4+i*4));}
 func_080D314C(d2,d2,32);
 *(FrameData *)f=*d2;
 UPTILESI(o,i,0x7E4,(MEM_VRAM + 0x10000)+(base+i*15)*32,d2);
 UPPAL(o,i,0x7EC,o+0x73C+i*8);
 UPQ(o,i,0x7DC,SPR(o,0x7C8+i*4));
 }
 for(i=0,d3=DATA;i<=1;i++){
 u8 *f;
 f=(u8 *)(i*32+(u32)o)+0x88C;
 {FrameData *z_;frameOf(ANI(o,0x87C+i*4));}
 func_080D314C(d3,d3,32);
 *(FrameData *)f=*d3;
 UPTILESI(o,i,0x894,({u32 dd;dd=i*15+base;dd=(dd<<5)+(MEM_VRAM + 0x10960);dd;}),d3);
 UPPAL(o,i,0x89C,Fi(o,i,8,0x764));
 UPQ(o,i,0x88C,*(SpriteParams **)Fi(o,i,4,0x884));
 }
 {
 {u8 *f=o+0x8D4;{FrameData *z_;frameOf(ANI(o,0x8CC));}func_080D314C(DATA,DATA,32);
 *(FrameData *)f=*DATA;}
 {Transfer *pt=(Transfer *)DATA;UPTILES(o,o+0x8D4,(MEM_VRAM + 0x10D20)+base*32,pt);}
 {Transfers *v0=SceneContext_GetTransferQueue(o);u8 *t_=o+0x8E4;void *s_=*(void **)t_;i32 p_=Pal(o+0x774);void *e_=*(void **)t_;u32 n_=0;if(e_)n_=*(u16 *)(t_+4);{Transfers *vv=v0;MakeElem((Transfer *)DATA,s_,(MEM_PALETTE + 0x200)+p_*32,n_);{Transfer *pv=(Transfer *)DATA;pushTransfer(vv,pv);}}}
 {void *q_=SceneContext_GetResourceQueue(o);u8 *t_=o+0x8D4;void *d0=*(void **)t_;void *d_=d0;u32 n_=0;if(d_)n_=*(u16 *)(t_+4);func_0805E6E0(q_,d_,n_,SPR(o,0x8D0));}
 }
}
