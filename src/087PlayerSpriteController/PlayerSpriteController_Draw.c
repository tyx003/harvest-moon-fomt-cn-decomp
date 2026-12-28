#include "prelude.h"
#define PlayerSpriteController_Draw func_0802B2B0
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct ContextPair326 {i32 v[2];} ContextPair326;
static inline void context326(ContextPair326 *out,u8 *b){i32 a,c;a=*(i32*)b;c=*(i32*)(b+8);out->v[0]=a;out->v[1]=c;}
typedef struct RenderResult326 { u32 v[8]; } RenderResult326;
typedef struct Pair2B5 { u16 *p; u32 x; } Pair2B5;
typedef i32 (*DrawFn326)(i32,i32,i32,i32,i32,void*,i32,i32,void*);
void *func_080D30C8(void*,void*);
i32 func_080D30CC(void*,i32,void*);
u32 sub_0800E510(void*);
void func_08032424(void*,void*);
i32 func_08032694(i32,i32,i32);
void func_0803ABEC(i32,i32,i32,i32,i32);
void func_080A4244(void*,i32,void*);
void func_080A437C(void*,void*,i32);
extern u8 D_08311B64[];
static __inline__ RenderResult326 frame326(u8 *a,i32 off) {
 void *q;u32 *vt;u32 idx;u8 *anim;
 anim=a+off;q=*(void**)anim;vt=*(u32**)q;idx=*(u16*)(anim+12);{u8 **bp=(u8**)(a+off+4);idx*=4;
 return ((RenderResult326(*)(void*,u16))vt[4])(q,*(u16*)(*bp+idx));}
}
static __inline__ void update326(u8 *p,ContextPair326 *c,RenderResult326 *r) {
 if(p[60]) {
 func_080A4244(p,c->v[0],(u8*)r+8);
 if(p[61]) func_080A437C(p,(u8*)r+16,1);
 else if(!p[62]) {func_080A437C(p,(u8*)r+16,1);p[62]=1;}
 p[60]=0;
 }
}
static __inline__ void update326B(u8 *p,ContextPair326 *c,RenderResult326 *r) {
 if(p[60]) {
 {u8 *d=D_08311B64; if(HZ(d)){*(i32*)d=*(i16*)(d+2);}}
 func_080A4244(p,c->v[0],(u8*)r+8);
 if(p[61]) func_080A437C(p,(u8*)r+16,1);
 else if(!p[62]) {func_080A437C(p,(u8*)r+16,1);p[62]=1;}
 p[60]=0;
 }
}
static __inline__ u8 *p4(u8 *p){return p+4;}
static __inline__ u8 *p8(u8 *p){return p4(p)+4;}
static __inline__ u8 *p26(u8 *p){return p+16;}
static __inline__ i32 draw326(DrawFn326 fn,u8 *p,i32 ctx,i32 x,i32 y,i32 col,i32 z,RenderResult326 *r) {
i32 resource;u32 active;
resource=*(i32*)p;active=*(u32*)(p4(p)+4);
if((i32)(-active|active)<0) {i32 size=*(u16*)(p+12);return fn(ctx,x,y,col,z,r,resource,size,p26(p));}
return 0;
}
static __inline__ i32 draw326L(DrawFn326 fn,u8 *p,i32 ctx,i32 x,i32 y,i32 col,i32 zoff,RenderResult326 *r) {
i32 resource;u32 active;
resource=*(i32*)p;active=*(u32*)(p4(p)+4);
if((i32)(-active|active)<0) {i32 size=*(u16*)(p+12);return fn(ctx,x,y,col,0x8000-zoff,r,resource,size,p26(p));}
return 0;
}
static __inline__ u8 isone(u8 *p,i32 k) { return p[k]==1; }
#define VT(o,n) ((*(void***)(o))[(n)/4])
#define OVERLAY(o,index,slot) { Pair2B5 pair; void **vt; i32 v; u32 ix=(index); vt=*(void***)(o); \
 pair=((Pair2B5(*)(void*,u32))vt[3])(o,ix); \
 result=((RenderResult326(*)(void*,u16))vt[4])(o,*pair.p); \
 v=((i32(*)(void*,i32))VT(ctx,72))(ctx,slot); \
 ((void(*)(void*,i32,i32,i32))VT(ctx,84))(ctx,result.v[4],v,1); }
void PlayerSpriteController_Draw(u8 *a,u8 *b) {
 u8 *w=*(u8**)a; i32 kind=*(u16*)(w+4); u8 *ctx=*(u8**)w; i32 flag=a[68];
 i32 x=*(i32*)(w+8); i32 sx=x>>16; i32 y0=*(i32*)(w+12); i32 y=y0; i32 sy=y>>16; DrawFn326 drawFn; i32 k8;
 RenderResult326 result; RenderResult326 *rp,*rq; ContextPair326 contexts; ContextPair326 *cq;
 i32 k,r,dx,dy,z,dy2,v,y2,ex,ey; u32 i; ContextPair326 *cp; u8 *p,*o,*part,*o2; u8 *e,*pt; DrawFn326 drawFn2;
 drawFn=(DrawFn326)(MEM_IWRAM + 0x4DC); context326(&contexts,b);
 r=func_08032694(kind,sx,sy);a[139]=r;p=w+136;
 if(isone(p,0) && w[164]) {
 dx=((x+*(i32*)(p+4))>>16)-*(i16*)(b+12);y2=y+*(i32*)(p+8);dy=(y2>>16)-*(i16*)(b+14);z=0x8000-(y2>>16);
 if(isone(p,1+HZ(dy))) func_0803ABEC(((i32(*)(void*))VT(ctx,88))(ctx),*(i32*)(b+8),dx,dy,0);
 dy2=((y2-*(i32*)(p+20))>>16)-*(i16*)(b+14);k=2;
 if((*(i32*)(p+20)>>16)>15 && (kind>8||r==1))k=1;
 part=a+140;cq=(ContextPair326*)((u8*)&contexts+HZ(dy2));
 {i32 c=k+HZ(k);v=c<<2;v|=c;v|=c<<4;do{v|=c<<6;}while(0);}
 result=frame326(a,180);rq=&result;
 if(draw326(drawFn,part,contexts.v[1],dx,dy2,v,z,rq))update326(part,cq,rq);
 }
 drawFn2=(DrawFn326)(MEM_IWRAM + 0x4DC); k8=0x8000;for(i=0;i<6;i++) {
 cp=&contexts;
 e=a+208+i*72;
 {i32 bx=*(i16*)(b+12),by=*(i16*)(b+14);
 if(e[0]) {
 ex=*(i16*)(e+68)-bx;ey=*(i16*)(e+70)-by+HZ(by)+HZ(by)+HZ(by);pt=e+4;
 result=frame326(pt,40);rp=&result;
 if(draw326(drawFn2,pt,contexts.v[1],ex,ey,170,k8,rp))update326B(pt,cp,rp);
 if(HZ(ctx)){u32 a0=*(u32*)D_08311B64,a1=*(u32*)(D_08311B64+4),a2=*(u32*)(D_08311B64+8),a3=*(u32*)(D_08311B64+12);*(u32*)D_08311B64=a0^a1^a2^a3;}
 }}}
 func_08032424(a,b);
 if(flag||a[641]) {
 if(sub_0800E510(*(void**)(w+56))>79) {
 {i32 vv=((i32(*)(void*,i32))VT(ctx,72))(ctx,0);
 ((void(*)(void*,void*,i32,i32))VT(ctx,84))(ctx,D_08311B64,vv,1);}
 } else if(a[641]) {
 o=((u8*(*)(void*))VT(ctx,104))(ctx);
 OVERLAY(o,*(u16*)(w+34)+w[32],0)
 }
 if(*(u16*)(w+124)!=0xFFFF) {
 o2=((u8*(*)(void*))VT(ctx,100))(ctx);
 OVERLAY(o2,*(u16*)(w+124),2)
 }
 a[641]=0;
 }
}
