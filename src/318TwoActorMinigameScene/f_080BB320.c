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
i32 TilePaletteManager_PalettePool_HandleToIndex(i32,u32);
Transfers *SceneContext_GetTransferQueue(void *);
void *SceneContext_GetResourceQueue(void *);
void DmaTransfer_BuildCopyDescriptor(Transfer *,void *,u32,u16);
u32 func_0805E634(Anim *);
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
static inline i32 Pal(u8 *p){return TilePaletteManager_PalettePool_HandleToIndex((i32)p,WORD(p,4));}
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
 if(v->end!=v->cap){if(v->end!=0)*v->end=*val;v->end++;}
 else FillInsertCS(v,v->end,1,val);
}
#define DATA ((FrameData *)dmark)
#define ANIMOK(a) ((i32)(func_0805E634(a)<<30)<0)
void func_080BB320(u8 *o,i32 base) {
 u8 dmark[0];
 i32 i;

 u32 kp;
 for(i=0;i<=4;i++){
 if(ANIMOK(ANI(o,0x7B4+i*4))){
 u8 *f;
 f=o+0x7DC+i*32;
 {FrameData *z_;frameOf(ANI(o,0x7B4+i*4));}
 func_080D314C(DATA,DATA,32);
 *(FrameData *)f=*DATA;
 UPTILESI(o,i,0x7E4,((i*15+base+(((u32)(u16)(u32)(i))>>16))<<5)+(MEM_VRAM + 0x10000),DATA);
 UPPAL(o,i,0x7EC,o+0x73C+i*8);
 }
 UPQ(o,i,0x7DC,SPR(o,0x7C8+i*4));
 }
 for(i=0;i<=1;i++){
 {u32 t4=i*4;u32 ka=0xB48,kb=0xB40;if(WORD(o+ka,t4)!=WORD(o+kb,t4)){
 func_0805E5A4(*(Anim **)Fi(o,i,4,0x87C),func_080BB2C4(o,1,i,WORD(o+kb,t4)));
 WORD(o+ka,t4)=WORD(o+kb,t4);
 }}
 if(ANIMOK(*(Anim **)Fi(o,i,4,0x87C))){
 u8 *f;
 f=(u8 *)(i*32+(u32)o)+0x88C;
 {FrameData *z_;frameOf(*(Anim **)Fi(o,i,4,0x87C));}
 func_080D314C(DATA,DATA,32);
 *(FrameData *)f=*DATA;
 UPTILESI(o,i,0x894,({u32 dd;dd=i*15+base;dd=(dd<<5)+(MEM_VRAM + 0x10960);dd;}),DATA);
 UPPAL(o,i,0x89C,Fi(o,i,8,0x764));
 }
 UPQ(o,i,0x88C,*(SpriteParams **)Fi(o,i,4,0x884));
 }
 if(WORD(o,0xB54)!=WORD(o,0xB50)){
 func_0805E5A4(ANI(o,0x8CC),func_080BB2C4(o,2,0,WORD(o,0xB50)));
 WORD(o,0xB54)=WORD(o,0xB50);
 }
 if(ANIMOK(ANI(o,0x8CC))){
 {u8 *f=o+0x8D4;{FrameData *z_;frameOf(ANI(o,0x8CC));}func_080D314C(DATA,DATA,32);
 *(FrameData *)f=*DATA;}
 {Transfer *pt=(Transfer *)DATA;UPTILES(o,o+0x8D4,(MEM_VRAM + 0x10D20)+base*32,pt);}
 {Transfers *v0=SceneContext_GetTransferQueue(o);u8 *t_=o+0x8E4;void *s_=*(void **)t_;i32 p_=Pal(o+0x774);void *e_=*(void **)t_;u32 n_=0;if(e_)n_=*(u16 *)(t_+4);{Transfers *vv=v0;MakeElem((Transfer *)DATA,s_,(MEM_PALETTE + 0x200)+p_*32,n_);{Transfer *pv=(Transfer *)DATA;pushTransfer(vv,pv);}}}
 }
 {void *q_=SceneContext_GetResourceQueue(o);u8 *t_=o+0x8D4;void *d0=*(void **)t_;void *d_=d0;u32 n_=0;if(d_)n_=*(u16 *)(t_+4);func_0805E6E0(q_,d_,n_,SPR(o,0x8D0));}
}
