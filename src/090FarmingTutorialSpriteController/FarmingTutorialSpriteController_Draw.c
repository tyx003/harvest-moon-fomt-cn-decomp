#include "prelude.h"
#define FarmingTutorialSpriteController_Draw func_0802BD78
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
void func_08032424(void*,void*);
i32 func_08032694(i32,i32,i32);
void sub_0803AE6C(void*,i32,i32,i32,i32);
void func_080A4244(void*,i32,void*);
void func_080A437C(void*,void*,i32);
typedef struct {i32 a,b;} PairBF;
typedef struct {u32 w[8];} FrameBF;
typedef struct {void *root;u16 kind,pad;i32 x,y;u8 gap[40];u8 active,shadow;u16 pad2;i32 dx,dy;u32 rest[2];i32 height;} BaseBF;
typedef struct {i32 a,b,c;i16 x,y;} InputBF;
typedef struct {u8 active,shadow;u16 pad;i32 dx,dy;u32 rest[2];i32 height;} PosBF;
static inline PairBF *pairBF(PairBF *out,InputBF *input){i32 a=input->a,b=input->c;out->a=a;out->b=b;return out;}
static inline i32 boolBF(u8 *p){i32 b=0;if(*p==1)b=1;return b;}
static inline u8 *byteBF(void *p){return p;}
static inline void *getBF(void *p,i32 slot){return ((void*(*)(void*))(*(void**)(*(u8**)p+slot)))(p);}
static inline u8 **tableBF(u8*a){return (u8**)(a+4);}
static inline u32 indexBF(u8*a){return *(u16*)(a+12);}
static inline u32 entryBF(u8*a,u32 i){u8 **t=tableBF(a);u32 off=i*4;return *(u16*)(*t+off);}
static inline void frameBF(FrameBF*out,u8*a){void*p=*(void**)a;((void(*)(void*,void*,u32))(*(void**)(*(u8**)p+16)))(out,p,entryBF(a,indexBF(a)));}
typedef struct {u16 *p;u32 extra;} RecBF;
typedef i32 (*DrawFnBF)(i32,i32,i32,i32,i32,void*,i32,i32,void*);
static __inline__ FrameBF frameR(u8 *a,i32 off){void *q;u32 *vt;u32 idx;u8 *anim;
 anim=a+off;q=*(void**)anim;vt=*(u32**)q;
 return ((FrameBF(*)(void*,u16))vt[4])(q,entryBF(anim,indexBF(anim)));}
static __inline__ void updBF(u8 *p,PairBF *c,FrameBF *r){
 if(p[60]){func_080A4244(p,c->a,(u8*)r+8);
 if(p[61])func_080A437C(p,(u8*)r+16,1);
 else if(!p[62]){func_080A437C(p,(u8*)r+16,1);p[62]=1;}
 p[60]=0;}}
static __inline__ u8 *p4BF(u8 *p){return p+4;}
static __inline__ u8 *p8BF(u8 *p){return p4BF(p)+4;}
static __inline__ i32 drawR(DrawFnBF fn,u8 *p,i32 ctx,i32 x,i32 y,i32 col,i32 z,FrameBF *r){
i32 resource;u32 active;
resource=*(i32*)p;{u8*q=p+4;active=*(u32*)(q+4);}
if((i32)(-active|active)<0){i32 size=*(u16*)(p+12);u8*pp=p+16;return fn(ctx,x,y,col,z,r,resource,size,pp);}
return 0;}
void FarmingTutorialSpriteController_Draw(u8 *p,InputBF *input){
DrawFnBF drawFn;FrameBF frame;PairBF pair;RecBF record;
i32 kind,old,fy,seq,x,depth,y;PairBF *pairp;u8 *status;i32 fx;
i32 y1;
BaseBF *base;
void *root;
i32 worldY,mode,flags,drawn,tx,ty;
u8 *seqdest;
PosBF *pos;FrameBF*fr;
u8 *obj;
drawFn=(DrawFnBF)(MEM_IWRAM + 0x4DC);base=*(BaseBF**)p;kind=base->kind;do{do{do{do{do{root=base->root;}while(0);}while(0);}while(0);}while(0);}while(0);do{do{do{do{do{do{old=p[0x44];}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);fx=base->x;tx=fx>>16;{i32 t=base->y;fy=t+HZ(t);ty=t>>16;}
do{pairBF(&pair,input);}while(0);
seq=func_08032694(kind,tx,ty);
do{seqdest=p+0x8b;}while(0);*seqdest=(u8)seq;
worldY=(i32)base+0x38;do{pos=(PosBF*)(worldY+HZ(seq));}while(0);
if(boolBF(&pos->active)){
i32 x0=(fx+pos->dx)>>16;
InputBF *in0;
i32 ix;
if(HZ(x0))x0+=1;
in0=input;
if(HZ(x0)){in0=(InputBF*)(x0+1);*(i32*)in0=x0;}
ix=in0->x;
if(HZ(ix))in0=(InputBF*)worldY;
x=x0-ix;
worldY=fy+pos->dy;y1=(worldY>>16)-in0->y;depth=0x8000-(worldY>>16)+HZ(fy);
if(boolBF(&pos->shadow))sub_0803AE6C(getBF(root,0x58),input->c,x,y1,0);
y=((worldY-pos->height)>>16)-input->y;
if(kind<=8){mode=1;if(seq!=1)mode=2;}else mode=1;
obj=p+0x8c;pairp=&pair;
{ i32 m4; flags = HZ(worldY) | (mode << 2) | mode; m4 = mode << 4; if (HZ(obj)) m4 = 0; flags = flags | m4 | (mode << 6); }
frame=frameR(p,0xb4);do{fr=&frame;}while(0);
drawn=drawR(drawFn,obj,pairp->b,x,y,flags,depth,fr);
if(drawn)updBF(obj,pairp,fr);
}
do{func_08032424(p,input);}while(0);
if(old&&!boolBF(&pos->active)&&*(u16*)(p+0xcc)!=0xffff){
void *resource;void *vt;void *image;void *rt=root;u32 id;if(HZ(p)){rt=0;}
resource=((void*(*)(void*))(*(void**)(*(u8**)rt+0x64)))(root);id=*(u16*)(p+0xcc);vt=*(void**)resource;
record=((RecBF(*)(void*,u32))(*(void**)((u8*)vt+12)))(resource,id);
frame=((FrameBF(*)(void*,u32))(*(void**)((u8*)vt+16)))(resource,*record.p);
image=((void*(*)(void*,i32))(*(void**)(*(u8**)rt+0x48)))(root,2);
((void(*)(void*,u32,void*,i32))(*(void**)(*(u8**)rt+0x54)))(root,frame.w[4],image,1); if(HZ((u32)rt)){*p=77;}
}
}
