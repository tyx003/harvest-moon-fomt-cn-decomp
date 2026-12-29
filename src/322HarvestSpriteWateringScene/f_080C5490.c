/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u32 a,b,c,d;} Transfer;
typedef struct {Transfer *begin,*end,*unused,*cap;} Transfers;
typedef struct {u16 x,y,palette,tile,flags; u32 c; u8 a,b; u32 d; u8 enabled;} SpriteParams;
typedef struct {void *data; u16 size,pad;} DataSpan;
typedef struct {DataSpan image,tiles,palette,extra;} FrameData;
typedef struct {void **resource; u16 *sequence; u32 a; u16 frame,b; u32 c;} Anim;
typedef struct {void *owner; u32 id;} Handle;
void sub_08007888(void *); void sub_08007C3C(void *,u32); u32 sub_08007B68(void *,i32); void sub_080079FC(void *,i32);
i32 TilePaletteManager_TilePool_ResolveHandle(void *,u32); i32 TilePaletteManager_PalettePool_HandleToIndex(void *,u32); void sub_080073F4(void *,u32); void sub_08007198(void *,i32);
void *__builtin_new(u32); void func_08000608(void *);
Anim *func_0805E568(void *,void *,i32,i32); void func_0805E5A4(Anim *,u16);
Transfers *SceneContext_GetTransferQueue(void *); void *SceneContext_GetResourceQueue(void *);
void DmaTransfer_BuildCopyDescriptor(Transfer *,void *,u32,u16);
void sub_0805E9B0(void *,void *,u16,SpriteParams *);
void *func_080CFA7C(u32); void func_080CFAE4(void *); void *sub_080D3C0C(u32);
void func_080D314C(void *,const void *,u32);
extern u8 D_08107DC4[];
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
static inline void *allocCS(u32 bytes){void *p;p=func_080CFA7C(bytes);if(!p)p=sub_080D3C0C(bytes);return p;}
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
void func_080C2780(void *);void SceneContext_UpdateFrame(void *);
void *SceneContext_GetTaskQueue(void *);void ScreenFade_StartTowardFull(void *,i32,i32,i32);void ScreenFade_StartTowardZero(void *,i32,i32,i32);
void func_0804E98C(i32,void *,i32);void func_0804E8BC(u32,void *,i32);void sub_0804E7B4(u32,void *,i32);void func_0804E780(u32,void *,i32,i32,void *,i32,i32);
static inline void enq2(u8 *o,u8 **pp){u8 *q=SceneContext_GetTaskQueue(o);((void (*)(void *,void *))(*(void **)(*(u8 **)(q+8)+16)))(q,*pp);}
static inline void SetDec(u8 *b,i32 k,u8 *t){*b=k;func_0804E98C(k,t,0);}
static inline i32 busy(u8 *o){i32 x;do{do{x=**(i32 **)(o+0x544);}while(0);}while(0);return ((-x)|x)<0;}
static inline void enqueue(u8 *o){u8 *q=SceneContext_GetTaskQueue(o);((void (*)(void *,void *))(*(void **)(*(u8 **)(q+8)+16)))(q,*(void **)(o+0x544));}
#define DATA ((FrameData *)dmark)
void func_080C5490(u8 *o){
 u8 text[8];u8 dmark[0];i32 count;u32 zz;
 count=0;zz=0;
 *(u16 *)(*(u8 **)(o+0x5f0)+16)=count;
 *(u16 *)(*(u8 **)(o+0x5a0)+16)=count;
 *(u16 *)(*(u8 **)(o+0x728)+16)=256+HZ(o);
 func_0805E5A4(*(Anim *volatile *)(o+0x728),6);
 o[0x8c5]=0;*(i32 *)(o+0x8bc)=3;o[0x8c4]=1;func_080C2780(o);
 while(*(i32 *)(o+0x89c)==5){
  SceneContext_UpdateFrame(o);
  if(*(i32 *)(o+0x8ac)<=1){
   if(count==180){
    (*(i32 *)(o+0x8ac))++;*(i32 *)(o+0x89c)=2;o[0x969]=0;
    {Anim *a=func_0805E568(__builtin_new(20),PTR(o,0x520),0,256);Anim **s=(Anim **)(o+0x550);if(a!=*s)func_08000608(*s);*s=a;}
    func_0805E5A4(ANI(o,0x550),0);
    {u8 *f=o+0x558;frameV(ANI(o,0x550));func_080D314C(DATA,DATA,32);*(FrameData *)f=*DATA;}
    {Transfers *v0=SceneContext_GetTransferQueue(o);u8 *t_=o+0x560;void *s_=*(void **)t_;Handle *hd=(Handle *)(o+0x844);i32 p_=TilePaletteManager_TilePool_ResolveHandle(hd,hd->id);void *d2=*(void **)t_;u32 n_=0;if(d2)n_=*(u16 *)(t_+4);MakeElem((Transfer *)DATA,s_,(MEM_VRAM + 0x10000)+p_*32,n_);pushTransfer(v0,(Transfer *)DATA);}
    {Transfers *v0=SceneContext_GetTransferQueue(o);u8 *t_=o+0x568;void *d2=*(void **)t_;void *s_=d2;u32 n_=0;if(d2)n_=*(u16 *)(t_+4);{Transfers *vv=v0;MakeElem((Transfer *)DATA,s_,(MEM_PALETTE + 0x260),n_);pushTransfer(vv,(Transfer *)DATA);}}
    o[0x96e]+=o[0x96f];o[0x96f]=zz;o[0x979]=zz;o[0x97a]=zz;o[0x8c5]=zz;
   }
   count++;
  }else{*(i32 *)(o+0x89c)=6;o[0x96e]+=o[0x96f];}
  func_080C2780(o);
 }
 if(*(i32 *)(o+0x89c)==2){u32 size1,size2;
  {u8 **pp=(u8 **)(o+0x544);u8 *se=*pp;i32 x=*(i32 *)se;if(((-x)|x)>=0){{i32 id=0x889;ScreenFade_StartTowardFull(se+12,id,1,1);}enq2(o,pp);}
  {i32 y=*(i32 *)pp;y=*(i32 *)y;if(((-y)|y)<0)do{u32 d1,d2;SceneContext_UpdateFrame(o);func_080C2780(o);d1=(u32)o;d2=d1^7;d1=d2^9;d2=d1^5;d1=d2^3;}while(busy(o));}}
  {u8 **pp=(u8 **)(o+0x544);u8 *se=*pp;{i32 id=0x889;ScreenFade_StartTowardZero(se+12,id,1,1);}enq2(o,pp);}
  {u8 *q=*(u8 **)(o+0x5f0);u32 full=256;i32 zero=0;*(u16 *)(q+16)=full;*(u16 *)(*(u8 **)(o+0x5a0)+16)=full;*(u16 *)(*(u8 **)(o+0x728)+16)=full;
  SetDec(o+0x97b,25,text);
  {u16 *p=(u16 *)&size1;u32 a=4,b=2;p[0]=a;p[1]=b;}sub_0804E7B4(size1,o+12,0);{i32 one=1;
  {u16 *p=(u16 *)&size2;p[0]=4;p[1]=2;}func_0804E780(size2,o+12,0,0,text,zero,one);}
  {Transfers *v0=SceneContext_GetTransferQueue(o);Handle *hd=(Handle *)(o+0x83c);i32 p_=TilePaletteManager_TilePool_ResolveHandle(hd,hd->id);{Transfers *vv=v0;MakeElem((Transfer *)DATA,o+12,(MEM_VRAM + 0x10000)+p_*32,full);pushTransfer(vv,(Transfer *)DATA);}}}
 }
}
