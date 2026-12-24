/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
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

typedef struct { u16 x,y,pal,tile,mode; u32 a; u8 b,c; u32 d; u8 enabled; } DrawConfig79;
typedef struct {void *p;u16 n;} DrawRef79;
typedef struct {DrawRef79 refs[4];} DrawFrame79;
typedef struct {u32 w[4];} Upload79;
typedef struct {Upload79 *begin,*end,*unused,*limit;} UploadVector79;
typedef struct {u64 y:8,aff:2,mode:2,mosaic:1,color:1,shape:2,x:9,matrix:3,flipx:1,flipy:1,size:2,tile:10,priority:2,palette:4,unused:16;} SpriteBits79;
typedef union {SpriteBits79 f;u32 w[2];u64 all;} Sprite79;
i32 TilePaletteManager_PalettePool_HandleToIndex(void*,i32);
i32 TilePaletteManager_TilePool_ResolveHandle(void*,i32);
UploadVector79 *SceneContext_GetTransferQueue(void*);
u8 *SceneContext_GetResourceQueue(void*);
void DmaTransfer_BuildCopyDescriptor(void*,void*,i32,u16);
void func_0805E634(void*);
void func_0805E6E0(void*,void*,u16,void*);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void*);
void func_080D314C(void*,void*,u32);
#define F79(p,o,t) (*(t *)((u8*)(p)+(o)))
static inline i32 GetTile79(u8*p){return TilePaletteManager_TilePool_ResolveHandle(p,F79(p,4,i32));}
static inline u16 GetPal79(u8*p){return TilePaletteManager_PalettePool_HandleToIndex(p,F79(p,4,i32));}
static inline void InitRef79(DrawRef79 *r){r->p=0;r->n=0;}
static inline void *RefP79(DrawRef79 *r){return r->p;}
static inline u16 RefN79(DrawRef79 *r){return r->p?r->n:0;}
static inline u16 RefNOnly79(DrawRef79 *r){return r->n;}
static inline void Append79(u8 *p,Sprite79 *s){
 u32 n;u8 *dst;
 n=*p;
 if(n<=0x7F){dst=p+(n*8+4);*(u32*)dst=*(u32*)s;*(u16*)(dst+4)=*(u16*)((u8*)s+4);*p=n+1;}
}
static inline const u32 *Max79(const u32 *a,const u32*b){if(*a<*b)return b;return a;}
static inline void *Allocate79(u32 bytes){void *p=func_080CFA7C(bytes);if(p==0){p=func_080D3378(bytes);}return p;}
static inline Upload79 *AllocElems79(u32 n){return n!=0?(Upload79 *)Allocate79(n*sizeof(Upload79)):0;}
static inline void Copy79(Upload79 *d,Upload79*s){if(d)*d=*s;}
static inline Upload79 *UCopy79(Upload79 *first, Upload79 *last, Upload79 *result){
 for(;first!=last;first++,result++){Copy79(result,first);}
 return result;
}
static inline Upload79 *UFillN79(u32 n, Upload79 *first, Upload79 *x){
 for(;n!=0;n--,first++){Copy79(first,x);}
 return first;
}
static inline void FillInsert79(UploadVector79 *v, Upload79 *pos, u32 cnt, Upload79 *s){
 Upload79 *oldEnd,*newBase,*last;
 u32 size,n,count;
 oldEnd=pos;count=cnt;size=v->end-v->begin;n=size+*Max79(&size,&count);
 newBase=AllocElems79(n);
 last=newBase;
 last=UCopy79(((volatile UploadVector79 *)v)->begin,oldEnd,last);
 if(count==1){Copy79(last,s);last++;}
 else{last=UFillN79(count,last,s);}
 {Upload79 *l=v->end;Upload79 *p=v->begin;Upload79 *q=p;while(q!=l)q++;if(p)func_080CFAE4(p);}
 {Upload79 *ec=newBase+n;v->begin=newBase;v->end=last;v->limit=ec;}
}
static inline void Push79(UploadVector79*v,Upload79*s){
 if(v->end!=v->limit){Copy79(v->end,s);v->end++;}
 else{ FillInsert79(v, v->end, 1, s); }
}
static inline DrawFrame79 * const AsFrame79(DrawFrame79 *p){return p;}
static inline void GetFrame79(void *base, u8 *a, u8 *parent, i32 tblOff){
 void *res;void **vt;u32 idx;u8 *tp;u32 tbl;u16 value;u32 off;
 func_0805E634(a);
 res=F79(a,0,void*);
 vt=F79(res,0,void**);
 idx=F79(a,12,u16);
 tp=parent+tblOff;
 idx<<=2;
 tbl=*(u32 *)tp;
 value=*(u16 *)(tbl+idx);
 off=(value>>16)+0x3C;
 *AsFrame79((DrawFrame79 *)((u8*)base+off))=((DrawFrame79 (*)(void *, u32))vt[4])(res,value);
}
void func_0807A534(u8 *p){
 struct {DrawConfig79 config;DrawFrame79 frame;union {DrawFrame79 temp;Upload79 upload;} scratch;} l;
 Sprite79 sprite;
 i32 i;
 l.config.x=0;l.config.y=0;l.config.pal=0;l.config.tile=0;l.config.mode=0;l.config.a=0;l.config.b=0;l.config.c=0;l.config.d=0;l.config.enabled=0;
 InitRef79(&l.frame.refs[0]);InitRef79(&l.frame.refs[1]);InitRef79(&l.frame.refs[2]);InitRef79(&l.frame.refs[3]);
 sprite.w[0]&=~((u32)3<<8);sprite.w[0]&=~((u32)3<<10);sprite.w[0]|=(u32)1<<12;sprite.w[0]&=~((u32)1<<13);sprite.w[0]&=~((u32)3<<14);sprite.w[0]&=~((u32)7<<25);sprite.w[0]&=~((u32)1<<28);sprite.w[0]&=~((u32)1<<29);sprite.w[0]=(sprite.w[0]&~((u32)3<<30))|((u32)1<<30);
 {u32 pal;pal=GetPal79(p+0x828);pal=(pal&15)<<12;sprite.w[1]=(sprite.w[1]&0xffff0fff)|pal;}sprite.w[1]&=0xffff;sprite.w[1]=(sprite.w[1]&0xfffff3ff)|0x400;sprite.w[0]=(sprite.w[0]&0xffffff00)|4;
 for(i=0;i<=13;i++){
  u8 *gf=p+0x820;
  {u32 v,m;v=((i*16+8)&511)<<16;m=0xfe00ffff;sprite.w[0]=(m&sprite.w[0])|v;}
  {u32 t=(u32)((GetTile79(gf)+i*4)<<22)>>22;u32 m=0xFFFFFC00u;Sprite79 *s=&sprite;s->w[1]=(s->w[1]&m)|t;}
  Append79(SceneContext_GetResourceQueue(p),&sprite);
 }
 if(F79(p,0x844,i32)>0){
  UploadVector79 *v;i32 tile;u16 n;void *source;u8 *gfx;void *q;
  GetFrame79(&l,p+0x774,p,0x778);func_080D314C(&l.scratch.temp,&l.scratch.temp,32);l.frame=l.scratch.temp;
  l.config=F79(p,0x788,DrawConfig79);
  l.config.x=232;l.config.y=26;
  gfx=p+0x810;
  l.config.tile=GetTile79(gfx);
  l.config.pal=GetPal79(p+0x818);
  l.config.mode=2;l.config.enabled=1;
  v=SceneContext_GetTransferQueue(p);source=RefP79(&l.frame.refs[1]);
  tile=TilePaletteManager_TilePool_ResolveHandle(gfx,F79(gfx,4,i32));n=RefN79(&l.frame.refs[1]);
  DmaTransfer_BuildCopyDescriptor(&l.scratch.upload,source,(tile<<5)+(MEM_VRAM + 0x10000),n);
  Push79(v,&l.scratch.upload);
  {u8 *out;void *src2;void *pass;u16 n2;out=SceneContext_GetResourceQueue(p);src2=l.frame.refs[0].p;pass=src2;n2=0;if(pass)n2=l.frame.refs[0].n;func_0805E6E0(out,pass,n2,&l.config);}
 }
 if(F79(p,0x844,i32)<F79(p,0x848,i32)){
  UploadVector79 *v;i32 tile;u16 n;void *source;u8 *gfx;UploadVector79 *q;
  GetFrame79(&l,p+0x7a8,p,0x7ac);func_080D314C(&l.scratch.temp,&l.scratch.temp,32);l.frame=l.scratch.temp;
  l.config=F79(p,0x7bc,DrawConfig79);
  l.config.x=232;l.config.y=152;
  gfx=p+0x810;
  l.config.tile=TilePaletteManager_TilePool_ResolveHandle(gfx,F79(gfx,4,i32))+4;
  l.config.pal=GetPal79(p+0x818);
  l.config.mode=2;l.config.enabled=1;
  v=SceneContext_GetTransferQueue(p);source=RefP79(&l.frame.refs[1]);
  tile=TilePaletteManager_TilePool_ResolveHandle(gfx,F79(gfx,4,i32));n=RefN79(&l.frame.refs[1]);
  q=v;
  DmaTransfer_BuildCopyDescriptor(&l.scratch.upload,source,(tile<<5)+(MEM_VRAM + 0x10080),n);
  Push79(q,&l.scratch.upload);
  {u8 *out;void *src2;void *pass;u16 n2;out=SceneContext_GetResourceQueue(p);src2=l.frame.refs[0].p;pass=src2;n2=0;if(pass)n2=l.frame.refs[0].n;func_0805E6E0(out,pass,n2,&l.config);}
 }
 if(F79(p,0x80c,u8)){
  u16 n;void *source;void *pass;u8 *out;
  GetFrame79(&l,p+0x7dc,p,0x7e0);func_080D314C(&l.scratch.temp,&l.scratch.temp,32);l.frame=l.scratch.temp;
  l.config=F79(p,0x7f0,DrawConfig79);
  l.config.x=F79(p,0x852,u16);l.config.y=F79(p,0x854,u16);
  l.config.tile=GetTile79(p+0x830);
  l.config.pal=GetPal79(p+0x838);
  l.config.mode=1;l.config.enabled=1;
  out=SceneContext_GetResourceQueue(p);source=l.frame.refs[0].p;pass=source;n=0;if(pass)n=RefNOnly79(&l.frame.refs[0]);func_0805E6E0(out,pass,n,&l.config);
 }
}
